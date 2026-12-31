-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55863245, "Tatsunoko", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other monsters' effects.",
    props = { "indestructible_effect" },
  }
end)
