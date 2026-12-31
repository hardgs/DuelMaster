-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49814180, "Master Monk", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during the same turn.",
    props = { "attack_twice" },
  }
end)
