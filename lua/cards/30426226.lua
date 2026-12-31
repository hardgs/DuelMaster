-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30426226, "Switcheroroo", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If you control the same number of monsters as your opponent, switch control of all those monsters.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
