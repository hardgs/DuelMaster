-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72575145, "Demotion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Downgrade the monster equipped with this card by 2 Levels.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
