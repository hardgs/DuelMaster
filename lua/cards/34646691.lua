-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34646691, "Stumbling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Any monster that is Normal Summoned, Flip Summoned or Special Summoned is changed to Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
