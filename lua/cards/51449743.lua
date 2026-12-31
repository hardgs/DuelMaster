-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51449743, "Chain Detonation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card was activated as Chain Link 4 or higher, return this card to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
