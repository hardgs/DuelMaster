-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99518961, "Restructer Revolution", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inflict 200 points of damage to your opponent's Life Points for each card in your opponent's hand.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
