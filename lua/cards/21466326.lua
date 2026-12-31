-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21466326, "Blasting the Ruins", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 3000 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 3000, who = "opponent" })
    end,
  }
end)
