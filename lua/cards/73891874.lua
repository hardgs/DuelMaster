-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73891874, "White-Horned Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Normal or Special Summoned: Target up to 5 Spell Cards in your opponent's Graveyard; banish those target(s), and if you do, this card gains 300 ATK for each card banished by this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = "grave", who = "opponent", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
