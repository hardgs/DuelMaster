-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12296376, "Wattwoodpecker", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during each Battle Phase.",
    props = { "attack_twice" },
  }
end)
