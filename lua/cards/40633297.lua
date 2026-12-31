-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40633297, "Bad Reaction to Simochi", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "As long as this card remains face-up on the field, any effect of increasing your opponent's Life Points is changed to inflict the same amount of points in damage to your opponent's Life Points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
