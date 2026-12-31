-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85446833, "Zerozerock", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent cannot target face-up Attack Position monsters with 0 ATK for attacks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
