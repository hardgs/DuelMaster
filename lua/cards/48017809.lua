-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48017809, "Mirage Tube", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "This card cannot be activated from your hand. Activate only when a face-up monster you control is selected as an attack target. Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
