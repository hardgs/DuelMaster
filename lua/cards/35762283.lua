-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35762283, "Heart of the Underdog", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During your Draw Phase, when you draw a Normal Monster(s): You can reveal it; draw 1 more card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
