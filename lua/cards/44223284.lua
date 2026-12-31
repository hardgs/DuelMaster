-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44223284, "Abyssal Kingshark", function(c)
  c:continuous{
    range = { "monster" },
    description = "if this card would be destroyed by an effect that does not target it, it is not destroyed.",
    props = { "indestructible_effect" },
  }
end)
