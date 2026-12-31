-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98444741, "Accumulated Fortune", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only as Chain Link 4 or higher. Draw 2 cards. You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
