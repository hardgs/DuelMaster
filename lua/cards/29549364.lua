-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29549364, "Mask of Restrict", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can Tribute cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
