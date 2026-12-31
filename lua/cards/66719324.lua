-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66719324, "Rain of Mercy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increases the Life Points of both players by 1000 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
