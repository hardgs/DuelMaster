-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48700891, "Memory Crusher", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card successfully attacks directly, inflict 100 damage to your opponent for each card in their Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
