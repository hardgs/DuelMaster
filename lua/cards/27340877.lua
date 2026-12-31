-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27340877, "DNA Checkup", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-down monster you control. Your opponent declares 2 Attributes. Reveal the selected monster. If its Attribute is one of the declared Attributes, your opponent draws 2 cards. If not, you draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "opponent" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
