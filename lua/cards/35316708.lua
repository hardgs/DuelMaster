-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35316708, "Time Seal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Skip the Draw Phase of your opponent's next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
