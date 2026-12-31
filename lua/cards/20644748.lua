-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20644748, "Spatial Collapse", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card if both you and your opponent each have 5 or less cards on the field. The maximum number of cards that each player can have on the field is 5.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
