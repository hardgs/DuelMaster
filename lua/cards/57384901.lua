-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57384901, "Interdimensional Warp", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select a monster you control and a monster with an A-Counter(s) your opponent controls. Switch control of those monsters.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
