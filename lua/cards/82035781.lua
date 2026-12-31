-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82035781, "Twinheaded Beast", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during the same Battle Phase.",
    props = { "attack_twice" },
  }
end)
