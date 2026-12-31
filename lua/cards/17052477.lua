-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17052477, "Guarded Treasure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by discarding 5 cards; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While this card is on the field, draw 2 cards instead of 1 for your normal draw during your Draw Phase.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
