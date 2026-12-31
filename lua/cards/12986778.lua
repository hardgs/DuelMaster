-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12986778, "Boon of the Meklord Emperor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If the only face-up monsters on the field are 2 \"Meklord\" monsters: Draw 2 cards. You cannot conduct your Battle Phase the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
