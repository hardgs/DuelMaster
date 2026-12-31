-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9995766, "Imperial Custom", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Face-up Continuous Traps cannot be destroyed by battle or card effect, except \"Imperial Custom\". You can only control 1 \"Imperial Custom\".",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
