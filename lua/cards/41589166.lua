-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41589166, "Tenkabito Shien", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by the effects of Trap Cards.",
    props = { "indestructible_effect" },
  }
end)
