-- Shared Lua helpers for card scripts. Compiled once to src/game/scripts/dist/kit.js by
-- scripts/build-cards.js and imported by card scripts as `kit.<name>(...)`.
--
-- Card scripts stay plain Lua: each effect (condition / cost / target / operation / continuous)
-- describes what it does, and these helpers do the common work: card filters, choosing cards,
-- conditions, costs, and resolution steps. Every helper goes through the normal Game API.

-- ------------------------------------------------------------------ basics
local function kit_player(g, who)
  if who == 'opponent' then return g.opponent end
  return g.player
end

local function kit_players(g, who)
  if who == 'both' then return { g.player, g.opponent } end
  return { kit_player(g, who) }
end

local function kit_clone(d)
  local t = {}
  if d ~= nil then
    for k, v in pairs(d) do t[k] = v end
  end
  return t
end

local function kit_contains_ci(text, needle)
  if text == nil or needle == nil then return false end
  return string.find(string.lower(tostring(text)), string.lower(tostring(needle)), 1, true) ~= nil
end

local function kit_is_in(value, list)
  for i, x in ipairs(list) do
    if x == value then return true end
  end
  return false
end

-- ------------------------------------------------------------------ card filters
local function kit_kind_ok(kind, h)
  if kind == 'spelltrap' then return h:isSpell() or h:isTrap() end
  if kind == 'spell' then return h:isSpell() end
  if kind == 'trap' then return h:isTrap() end
  if kind == 'monster' then return h:isMonster() end
  return true
end

-- Does handle `h` match a card filter?  { kind, faceUp, pos, race, attribute, names, exclude,
-- level, levelMin, levelMax, atk, atkMin, atkMax, isNormal, isEffect, typeInc, nonTuner, isFusion,
-- isSynchro, isXyz, isLink, isRitual, isToken, excludeSelf }
local function kit_matches(f, h, g)
  if f == nil then return true end
  if f.kind ~= nil and not kit_kind_ok(f.kind, h) then return false end
  if f.faceUp ~= nil and h.faceUp ~= f.faceUp then return false end
  if f.pos ~= nil and h.position ~= f.pos then return false end
  if f.race ~= nil and h.race ~= f.race then return false end
  if f.attribute ~= nil and h.attribute ~= f.attribute then return false end
  if f.names ~= nil then
    local hit = false
    for i, n in ipairs(f.names) do
      if kit_contains_ci(h.name, n) then hit = true end
    end
    if not hit then return false end
  end
  if f.exclude ~= nil and kit_contains_ci(h.name, f.exclude) then return false end
  if f.level ~= nil and h.level ~= f.level then return false end
  if f.levelMax ~= nil and h.level > f.levelMax then return false end
  if f.levelMin ~= nil and h.level < f.levelMin then return false end
  if f.atk ~= nil and h.baseAtk ~= f.atk then return false end
  if f.atkMax ~= nil and h.baseAtk > f.atkMax then return false end
  if f.atkMin ~= nil and h.baseAtk < f.atkMin then return false end
  if f.isNormal and not h:isNormal() then return false end
  if f.isEffect and not h:isEffect() then return false end
  if f.typeInc ~= nil and not h:typeIncludes(f.typeInc) then return false end
  if f.nonTuner and h:isTuner() then return false end
  if f.isFusion and not h:isFusion() then return false end
  if f.isSynchro and not h:isSynchro() then return false end
  if f.isXyz and not h:isXyz() then return false end
  if f.isLink and not h:isLink() then return false end
  if f.isRitual and not h:isRitual() then return false end
  if f.isToken and not h:typeIncludes('Token') then return false end
  if f.excludeSelf and g.card ~= nil and h.uid == g.card.uid then return false end
  return true
end

-- All handles of a placement matching a filter.  where: monster | spelltrap | field | hand | grave
-- | banished | deck | extra
local function kit_where(where, g, p, f)
  if where == 'monster' then
    return g:monsters(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'spelltrap' then
    return g:spellTraps(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'hand' then
    return g:hand(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'grave' then
    return g:grave(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'banished' then
    return g:banished(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'deck' then
    return g:deck(p, function(h) return kit_matches(f, h, g) end)
  end
  if where == 'extra' then
    return g:extraDeck(p, function(h) return kit_matches(f, h, g) end)
  end
  local out = {}
  for i, h in ipairs(g:monsters(p, function(x) return kit_matches(f, x, g) end)) do out[#out + 1] = h end
  for i, h in ipairs(g:spellTraps(p, function(x) return kit_matches(f, x, g) end)) do out[#out + 1] = h end
  return out
end

-- ------------------------------------------------------------------ selectors
-- Cards a selector can point at.  sel: { t = 'target'|'self'|'event'|'chainCard'|'equipped'|'deckTop'
-- | 'cards'|'search', who?, where?, filter?, n? }
local function kit_candidates(sel, g)
  if sel == nil then sel = { t = 'self' } end
  local t = sel.t
  if t == 'target' and sel.where == nil then return g.targets end
  if t == 'self' then
    if g.card ~= nil then return { g.card } end
    return {}
  end
  if t == 'event' then return g.eventCards end
  if t == 'chainCard' then
    if g.chainLink ~= nil and g.chainLink.card ~= nil then return { g.chainLink.card } end
    return {}
  end
  if t == 'equipped' then
    local uid = g:flag(g.card, 'equip')
    local h = g:find(uid)
    if h ~= nil and h.onField then return { h } end
    return {}
  end
  if t == 'deckTop' then return g:deckTop(g.player, sel.n or 1) end

  local f = kit_clone(sel.filter)
  local who = sel.who
  if who == nil then who = f.who end
  if who == nil then who = 'both' end
  local where = sel.where
  if where == nil then where = 'field' end
  local out = {}
  for i, p in ipairs(kit_players(g, who)) do
    for j, h in ipairs(kit_where(where, g, p, f)) do out[#out + 1] = h end
  end
  return out
end

-- Resolves a selector to at most n cards, asking the player when there is a choice.
local function kit_pick(g, sel, title)
  local pool = kit_candidates(sel, g)
  if #pool == 0 then return {} end
  local n = sel.n
  if n == nil then n = {} end
  local minv = n.min
  if minv == nil then minv = 1 end
  local maxv = n.max
  if maxv == nil then maxv = 1 end
  if minv > #pool then minv = #pool end
  if maxv > #pool then maxv = #pool end
  if maxv >= #pool and n.all then return pool end
  if minv == maxv and minv == #pool then return pool end
  if title == nil then title = 'Select cards' end
  return g:selectCards({ from = pool, min = minv, max = maxv, title = title })
end

-- ------------------------------------------------------------------ conditions
local function kit_num(v)
  if type(v) == 'number' then return v end
  return 0
end

local function kit_cmp(a, op, b)
  if op == '<=' then return a <= b end
  if op == '>=' then return a >= b end
  if op == '<' then return a < b end
  if op == '>' then return a > b end
  return a == b
end

local function kit_event_name_ok(evname, allowed)
  if allowed == nil then return false end
  if type(allowed) == 'table' then return kit_is_in(evname, allowed) end
  return allowed == evname
end

-- Evaluates a condition (synchronous, like every Lua `condition` function).
-- { t = 'and'|'or'|'selfOnField'|'selfLocation'|'selfPos'|'selfSummoned'|'equipped'|'lp'|'lpCompare'
-- | 'hand'|'zoneCount'|'control'|'controlCompare'|'chain'|'attack'|'phase'|'phaseEnd'|'event'|'unknown', ... }
local function kit_check_cond(g, cond, ev)
  if cond == nil then return true end
  if ev == nil then ev = g.event end
  local me = g.player
  local opp = g.opponent
  local t = cond.t
  if t == 'and' then
    for i, c in ipairs(cond.c) do
      if not kit_check_cond(g, c, ev) then return false end
    end
    return true
  end
  if t == 'or' then
    for i, c in ipairs(cond.c) do
      if kit_check_cond(g, c, ev) then return true end
    end
    return false
  end
  if t == 'selfOnField' then
    return g.card ~= nil and g.card.onField == true and g.card.faceUp == true
  end
  if t == 'selfLocation' then return g.card ~= nil and g.card.location == cond.where end
  if t == 'selfPos' then return g.card ~= nil and g.card.position == cond.pos end
  if t == 'selfSummoned' then return g.card ~= nil end
  if t == 'selfTargeted' then return true end
  if t == 'equipped' then
    local uid = g:flag(g.card, 'equip')
    local h = g:find(uid)
    return h ~= nil and h.onField == true
  end
  if t == 'lp' then return kit_cmp(g:lp(kit_player(g, cond.who)), cond.op, kit_num(cond.n)) end
  if t == 'lpCompare' then return kit_cmp(g:lp(me), cond.op, g:lp(opp)) end
  if t == 'hand' then return kit_cmp(#g:hand(kit_player(g, cond.who)), cond.op, kit_num(cond.n)) end
  if t == 'zoneCount' then
    local p = kit_player(g, cond.who)
    local c = 0
    if cond.where == 'deck' then
      c = g:deckCount(p)
    elseif cond.where == 'hand' then
      c = #g:hand(p)
    elseif cond.where == 'grave' then
      c = #g:grave(p)
    else
      c = #g:banished(p)
    end
    return kit_cmp(c, cond.op, kit_num(cond.n))
  end
  if t == 'control' then
    local p = kit_player(g, cond.who)
    local f = kit_clone(cond.filter)
    local w = 'field'
    if f.where == 'monster' or f.where == 'spelltrap' or f.where == 'field' or f.where == 'hand' or f.where == 'grave' or f.where == 'banished' or f.where == 'deck' or f.where == 'extra' then
      w = f.where
    end
    f.where = w
    f.excludeSelf = cond.excludeSelf
    local list = kit_where(w, g, p, f)
    local cnt = #list
    local n = cond.n
    local minv = 1
    local maxv = 99
    if n ~= nil then
      if n.min ~= nil then minv = n.min end
      if n.max ~= nil then maxv = n.max end
    end
    return cnt >= minv and cnt <= maxv
  end
  if t == 'controlCompare' then
    local a = #g:monsters(kit_player(g, cond.who))
    local other = g.player
    if cond.who == 'me' then other = g.opponent end
    local b = #g:monsters(other)
    if cond.op == '>' then return a > b end
    return a < b
  end
  if t == 'chain' then
    local l = g.chainLink
    if l == nil then return false end
    if cond.who == 'opponent' and l.player == g.player then return false end
    if cond.who == 'me' and l.player ~= g.player then return false end
    if cond.kind == 'spell' and not l.card:isSpell() then return false end
    if cond.kind == 'trap' and not l.card:isTrap() then return false end
    if cond.kind == 'monster' and not l.card:isMonster() then return false end
    return true
  end
  if t == 'attack' then
    local a = g.attack
    if a == nil then return false end
    if cond.who == 'opponent' then return a.player ~= g.player end
    return true
  end
  if t == 'phase' then
    if g.phase ~= cond.phase then return false end
    if cond.who == 'opponent' then return not g.isMyTurn end
    if cond.who == 'me' then return g.isMyTurn end
    return true
  end
  if t == 'phaseEnd' then return true end
  if t == 'event' then
    if ev == nil then return false end
    if cond.event ~= nil and not kit_event_name_ok(ev.name, cond.event) then return false end
    if cond.reason ~= nil and ev.reason ~= cond.reason then return false end
    if cond.who == 'opponent' and ev.player == g.player then return false end
    if cond.who == 'me' and ev.player ~= nil and ev.player ~= g.player then return false end
    return true
  end
  return true
end

-- ------------------------------------------------------------------ targets
-- Picks this effect's targets (skips cards that cannot be targeted) and records them.
local function kit_target(g, sel)
  local all = kit_candidates(sel, g)
  local pool = {}
  for i, h in ipairs(all) do
    if not g.host.hasProp(h.raw, 'cannot_be_targeted') then pool[#pool + 1] = h end
  end
  if #pool == 0 then return false end
  local n = sel.n
  local minv = 1
  local maxv = 1
  if n ~= nil then
    if n.min ~= nil then minv = n.min end
    if n.max ~= nil then maxv = n.max end
  end
  if minv > #pool then minv = #pool end
  if maxv > #pool then maxv = #pool end
  local picked
  if minv == maxv and minv == #pool then
    picked = pool
  else
    picked = g:selectCards({ from = pool, min = minv, max = maxv, title = 'Choose target(s)' })
  end
  if #picked == 0 then return false end
  g:setTargets(picked)
  if g.card == nil or not g.card:isMonster() then g:setFlag(g.card, 'equip', picked[1].uid) end
  return true
end

-- ------------------------------------------------------------------ costs
-- Pays a cost. Returns false when the player backs out.
local function kit_pay(g, cost)
  local me = g.player
  local op = cost.op
  if op == 'noop' then return true end
  if op == 'tributeSelf' then
    g:sendToGrave({ g.card }, { reason = 'tribute' })
    return true
  end
  if op == 'discardSelf' then
    g:discard({ g.card }, { reason = 'cost' })
    return true
  end
  if op == 'banishSelf' then
    g:banish({ g.card })
    return true
  end
  if op == 'revealSelf' then
    g:reveal({ g.card })
    return true
  end
  if op == 'sendSelfGrave' then
    g:sendToGrave({ g.card }, { reason = 'cost' })
    return true
  end
  if op == 'destroySelf' then
    g:destroy({ g.card })
    return true
  end
  if op == 'toDeckSelf' then
    g:toDeck({ g.card }, { position = 'shuffle' })
    return true
  end
  if op == 'detach' then
    local mats = {}
    if g.card.raw.materials ~= nil then
      for i, id in ipairs(g.card.raw.materials) do
        local h = g:find(id)
        if h ~= nil then mats[#mats + 1] = h end
      end
    end
    if #mats < cost.n then return false end
    for i = 1, cost.n do
      local m = mats[i]
      local keep = {}
      for j, id in ipairs(g.card.raw.materials) do
        if id ~= m.raw.instanceId then keep[#keep + 1] = id end
      end
      g.card.raw.materials = keep
      g:sendToGrave({ m })
    end
    return true
  end
  if op == 'payLp' then
    if g:lp(me) < cost.n then return false end
    g:damage(me, cost.n, { reason = 'cost' })
    return true
  end
  if op == 'payLpHalf' then
    g:damage(me, math.floor(g:lp(me) / 2), { reason = 'cost' })
    return true
  end
  if op == 'damageSelf' then
    if g:lp(me) <= cost.n then return false end
    g:damage(me, cost.n, { reason = 'cost' })
    return true
  end
  if op == 'discard' then
    local pool = g:hand(me, function(h)
      return kit_matches(cost.filter, h, g) and (g.card == nil or h.uid ~= g.card.uid)
    end)
    local picked = g:selectCards({ from = pool, min = cost.n, max = cost.n, title = string.format('Discard %d card(s)', cost.n) })
    if #picked < cost.n then return false end
    g:discard(picked, { reason = 'cost' })
    return true
  end
  if op == 'tribute' then
    local pool = g:monsters(me, function(h) return kit_matches(cost.filter, h, g) end)
    local picked = g:selectCards({ from = pool, min = cost.n, max = cost.n, title = string.format('Tribute %d monster(s)', cost.n) })
    if #picked < cost.n then return false end
    g:sendToGrave(picked, { reason = 'tribute' })
    return true
  end
  if op == 'banishFrom' or op == 'destroyFrom' or op == 'sendFrom' then
    local where = 'field'
    if cost.from == 'grave' then
      where = 'grave'
    elseif cost.from == 'hand' then
      where = 'hand'
    end
    local filter = kit_clone(cost.filter)
    if where == 'hand' then filter.excludeSelf = true end
    local pool = kit_candidates({ t = 'cards', who = 'me', where = where, filter = filter }, g)
    local verb = 'Send'
    if op == 'banishFrom' then
      verb = 'Banish'
    elseif op == 'destroyFrom' then
      verb = 'Destroy'
    end
    local label = where
    if where == 'grave' then label = 'GY' end
    local title = string.format('%s %d card(s) from your %s', verb, cost.n, label)
    local picked = g:selectCards({ from = pool, min = cost.n, max = cost.n, title = title })
    if #picked < cost.n then return false end
    if op == 'banishFrom' then
      g:banish(picked)
    elseif op == 'destroyFrom' then
      g:destroy(picked)
    else
      g:sendToGrave(picked, { reason = 'cost' })
    end
    return true
  end
  return true
end

-- ------------------------------------------------------------------ resolution steps
-- Runs one resolution step (draw, destroy, banish, summon, stat change, lock, equip, ...).
local function kit_op(g, op)
  if op == nil or op.op == 'noop' then return end
  local me = g.player
  local opp = g.opponent
  local sel = op.sel
  if sel == nil then sel = { t = 'self' } end
  local kind = op.op

  if kind == 'draw' then
    local targets = { kit_player(g, op.who) }
    if op.who == 'both' then targets = { me, opp } end
    for i, p in ipairs(targets) do
      if g:canDraw(p, op.n) then g:draw(p, op.n) end
    end
    return
  end
  if kind == 'mill' then
    g:mill(kit_player(g, op.who), op.n)
    return
  end
  if kind == 'millBanish' then
    local top = g:deckTop(me, op.n)
    if #top < op.n then return end
    g:banish(top, { faceDown = true })
    return
  end
  if kind == 'damage' then
    g:damage(kit_player(g, op.who), op.n)
    return
  end
  if kind == 'heal' then
    g:heal(kit_player(g, op.who), op.n)
    return
  end
  if kind == 'halveLp' then
    local p = kit_player(g, op.who)
    g:setLP(p, math.floor(g:lp(p) / 2))
    return
  end
  if kind == 'setLp' then
    g:setLP(kit_player(g, op.who), op.value)
    return
  end
  if kind == 'destroy' then
    g:destroy(kit_pick(g, sel, 'Choose cards to destroy'))
    return
  end
  if kind == 'banish' then
    g:banish(kit_pick(g, sel, 'Choose cards to banish'), { faceDown = op.faceDown == true })
    return
  end
  if kind == 'toHand' then
    g:toHand(kit_pick(g, sel, 'Choose cards to return to the hand'))
    return
  end
  if kind == 'toDeck' then
    g:toDeck(kit_pick(g, sel, 'Choose cards to return to the Deck'), { position = op.pos or 'shuffle' })
    return
  end
  if kind == 'toGrave' then
    g:sendToGrave(kit_pick(g, sel, 'Choose cards to send to the GY'))
    return
  end
  if kind == 'toExtra' then
    g:toExtraDeck(kit_pick(g, sel))
    return
  end
  if kind == 'discard' then
    local pool = g:hand(me, function(h)
      return kit_matches(op.filter, h, g) and (g.card == nil or h.uid ~= g.card.uid)
    end)
    local picked = g:selectCards({ from = pool, min = op.n, max = op.n, title = string.format('Discard %d card(s)', op.n) })
    g:discard(picked, { reason = 'discard' })
    return
  end
  if kind == 'discardRandom' then
    local p = kit_player(g, op.who)
    if op.who == 'me' then
      local pool = g:hand(me)
      local picked = g:selectCards({ from = pool, min = op.n, max = op.n, title = string.format('Discard %d card(s)', op.n) })
      g:discard(picked, { reason = 'discard' })
      return
    end
    local hand = {}
    for i, h in ipairs(g:hand(p)) do hand[#hand + 1] = h end
    local i = 1
    while i <= op.n and #hand > 0 do
      local k = g:random(#hand) + 1
      local h = hand[k]
      table.remove(hand, k)
      g:discard({ h }, { reason = 'discard' })
      i = i + 1
    end
    return
  end
  if kind == 'add' then
    local pool = kit_candidates(sel, g)
    if #pool == 0 then return end
    local picked = kit_pick(g, sel, 'Choose a card to add to your hand')
    if #picked == 0 then return end
    g:toHand(picked)
    g:reveal(picked)
    if sel.where == 'deck' or sel.t == 'deckTop' then g:shuffle(me) end
    return
  end
  if kind == 'summon' then
    if op.unequip then
      g:specialSummon(g.card, { position = 'attack' })
      return
    end
    local pool = kit_candidates(sel, g)
    local pickable = {}
    for i, h in ipairs(pool) do
      if h.location ~= 'monster' then pickable[#pickable + 1] = h end
    end
    local zones = g:freeMonsterZones(me)
    if #pickable == 0 or zones == 0 then return end
    local minv = 1
    local maxv = 1
    if sel.n ~= nil then
      if sel.n.min ~= nil then minv = sel.n.min end
      if sel.n.max ~= nil then maxv = sel.n.max end
    end
    minv = math.min(minv, #pickable)
    maxv = math.min(maxv, #pickable)
    minv = math.min(minv, zones)
    maxv = math.min(maxv, zones)
    local chosen = g:selectCards({ from = pickable, min = minv, max = maxv, title = 'Choose a monster to Special Summon' })
    for i, h in ipairs(chosen) do
      if g:freeMonsterZones(me) > 0 then g:specialSummon(h, { position = op.pos or 'attack' }) end
    end
    return
  end
  if kind == 'stat' then
    local cards = kit_pick(g, sel)
    for i, h in ipairs(cards) do
      g:modifyStat(h, { atk = op.atk or 0, def = op.def or 0 }, { duration = op.dur or 'end_turn' })
    end
    return
  end
  if kind == 'setStat' then
    local cards = kit_pick(g, sel)
    for i, h in ipairs(cards) do
      if op.key == 'def' then
        g:modifyStat(h, { setDef = op.value }, { duration = 'permanent' })
      else
        g:modifyStat(h, { setAtk = op.value }, { duration = 'permanent' })
      end
    end
    return
  end
  if kind == 'addProp' then
    local cards = kit_pick(g, sel)
    local dur = op.dur or 'end_turn'
    for i, h in ipairs(cards) do
      g:addProp(h, op.prop, { duration = dur })
      if op.prop2 ~= nil then g:addProp(h, op.prop2, { duration = dur }) end
    end
    return
  end
  if kind == 'negate' then
    g:negate(g.chainLink, { destroy = op.destroy == true })
    local nextOp = op["then"]
    if nextOp ~= nil then
      if type(nextOp) == 'table' and nextOp.op == nil then
        for i, sub in ipairs(nextOp) do kit_op(g, sub) end
      else
        kit_op(g, nextOp)
      end
    end
    return
  end
  if kind == 'negateAttack' then
    g:negateAttack()
    return
  end
  if kind == 'changePos' then
    local cards = kit_pick(g, sel)
    for i, h in ipairs(cards) do
      if op.pos == 'facedown' then
        if h:isMonster() then g:changePosition(h, 'facedown') end
      elseif op.pos == 'toggle' then
        if h:inAttackPosition() then
          g:changePosition(h, 'defense')
        else
          g:changePosition(h, 'attack')
        end
      else
        g:changePosition(h, op.pos)
      end
    end
    return
  end
  if kind == 'lock' then
    local targets = { kit_player(g, op.who) }
    if op.who == 'both' then targets = { me, opp } end
    for i, p in ipairs(targets) do
      if op.kind == 'summon' then
        if g.duel.summonLock == nil then g.duel.summonLock = {} end
        g.duel.summonLock[p] = g.duel.turnNumber
      else
        local all = {}
        for j, h in ipairs(g:hand(p)) do all[#all + 1] = h end
        for j, h in ipairs(g:spellTraps(p)) do all[#all + 1] = h end
        for j, h in ipairs(g:monsters(p)) do all[#all + 1] = h end
        for j, h in ipairs(all) do
          local skip = false
          if op.kind == 'spell' and not h:isSpell() then skip = true end
          if op.kind == 'trap' and not h:isTrap() then skip = true end
          if op.kind == 'monster' and not h:isMonster() then skip = true end
          if not skip then g:addProp(h, 'cannot_activate', { duration = op.dur or 'end_turn' }) end
        end
      end
    end
    return
  end
  if kind == 'noBattleDamage' then
    g:noBattleDamage(kit_player(g, op.who))
    return
  end
  if kind == 'lookDeck' then
    local top = g:deckTop(me, op.n)
    if #top == 0 then return end
    local pool = top
    if op.filter ~= nil then
      local filtered = {}
      for i, h in ipairs(top) do
        if kit_matches(op.filter, h, g) then filtered[#filtered + 1] = h end
      end
      pool = filtered
    end
    local chosen = {}
    if #pool > 0 then
      local cnt = op.add or 1
      if cnt > #pool then cnt = #pool end
      chosen = g:selectCards({ from = pool, min = cnt, max = cnt, title = 'Choose card(s) to add to your hand' })
    end
    g:reveal(top)
    g:toHand(chosen)
    for i, h in ipairs(top) do
      local keep = false
      for j, c in ipairs(chosen) do
        if c.uid == h.uid then keep = true end
      end
      if not keep then g:toDeck(h, { position = 'top' }) end
    end
    return
  end
  if kind == 'revealHand' then
    g:reveal(g:hand(kit_player(g, op.who)))
    return
  end
  if kind == 'shuffle' then
    g:shuffle(me)
    return
  end
  if kind == 'equip' then
    local target = g.targets[1]
    if target == nil then
      local picked = g:selectCards({ from = g:monsters('both', function(h) return h.faceUp == true end), min = 1, max = 1, title = 'Choose a monster to equip' })
      target = picked[1]
    end
    if target == nil then
      g:destroy({ g.card })
      return
    end
    g:setFlag(g.card, 'equip', target.uid)
    return
  end
  if kind == 'attach' then
    local target = g.targets[1]
    if target ~= nil then
      local mats = {}
      if target.raw.materials ~= nil then
        for i, id in ipairs(target.raw.materials) do mats[#mats + 1] = id end
      end
      mats[#mats + 1] = g.card.raw.instanceId
      target.raw.materials = mats
      g.duel.detach(g.card.raw)
    end
    return
  end
  if kind == 'pendulumSet' then
    return g.duel.placeInPendulumZone(g.card.raw, me)
  end
  return
end

-- ------------------------------------------------------------------ effect helpers
-- Is the event about "the right card"?  kind: 'card' (this card), 'by' (the card that caused it),
-- 'attacker', 'equipped' (the monster this card is equipped to), nil (any card).
local function kit_self_ok(g, kind)
  if kind == nil then return true end
  local ev = g.event
  local s = g.card
  if ev == nil or s == nil then return false end
  if kind == 'equipped' then
    local uid = g:flag(s, 'equip')
    return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid
  end
  local h = g.eventCard
  if kind == 'by' then h = ev.by end
  if kind == 'attacker' then h = ev.attacker end
  return h ~= nil and h.uid == s.uid
end

-- Does a continuous effect apply to `target`?  spec: { cond?, sel? }
local function kit_applies(g, target, spec)
  if spec.cond ~= nil and not kit_check_cond(g, spec.cond) then return false end
  local sel = spec.sel
  if sel == nil then sel = { t = 'self' } end
  if sel.t == 'self' then return g.card ~= nil and target.uid == g.card.uid end
  if sel.t == 'equipped' then return g:flag(g.card, 'equip') == target.uid end
  for i, h in ipairs(kit_candidates(sel, g)) do
    if h.uid == target.uid then return true end
  end
  return false
end

-- "for each X" multiplier of a continuous stat bonus.  per: { spec? } | { text? }
local function kit_count_per(g, per)
  if per == nil then return 1 end
  local spec = per.spec
  if spec == nil and per.text ~= nil then
    spec = { t = 'cards', who = 'both', where = 'grave', filter = { kind = 'any' } }
  end
  if spec == nil then return 1 end
  return #kit_candidates(spec, g)
end

-- "This card can attack directly" (used as a continuous prop on the card itself).
local function kit_direct_attack(g, target)
  return g.card ~= nil and target.uid == g.card.uid
end
