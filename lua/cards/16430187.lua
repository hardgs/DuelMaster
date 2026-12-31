-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16430187, "The Reliable Guardian", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Increase 1 face-up monster's DEF by 700 points until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
