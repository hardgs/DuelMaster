-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14365823, "Trickstar Divaridis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can inflict 200 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If your opponent Normal or Special Summons a monster(s): Inflict 200 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
