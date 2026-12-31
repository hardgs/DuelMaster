-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65676461, "Number 32: Shark Drake", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this attacking card destroys an opponent's monster by battle and sends it to the GY: You can detach 1 material from this card; Special Summon the destroyed monster to your opponent's field in Attack Position (but it loses 1000 ATK), and if you do, this card can make a second attack during this ",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local pick = kit.pick(g, { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "attack" }) end
      end
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
