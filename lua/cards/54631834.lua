-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54631834, "Terminal World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only during Main Phase 1. While this card is on the field, both players skip their Main Phase 2.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
