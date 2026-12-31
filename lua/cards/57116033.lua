-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57116033, "Winged Kuriboh", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this card on the field is destroyed and sent to the GY: For the rest of this turn, you take no battle damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
