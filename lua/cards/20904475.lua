-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20904475, "Kairo Ryu-Ge Emva", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; add 1 \"Ryu-Ge Realm - Sea Spires\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ryu-ge realm - sea spires" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if 2 or more monsters were sent from the hand and/or Deck to the GY this turn, except \"Kairo Ryu-Ge Emva\": You can Special Summon this card from your GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can place 1 \"Ryu-Ge Realm - Sea Spires\" you control on the bottom of the Deck; banish your opponent's entire hand, and if you do, they draw the same number of cards.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
