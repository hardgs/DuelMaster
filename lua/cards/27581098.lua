-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27581098, "Non-Fusion Area", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can Fusion Summon.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
