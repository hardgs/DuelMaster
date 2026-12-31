-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72144675, "Troposphere", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by the effects of Trap Cards.",
    props = { "indestructible_effect" },
  }
end)
