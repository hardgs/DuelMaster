-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74157028, "Cyber Twin Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can make a second attack during each Battle Phase.",
    props = { "attack_twice" },
  }
end)
