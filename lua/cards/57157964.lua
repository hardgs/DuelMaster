-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57157964, "Fossil Machine Skull Convoy", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
