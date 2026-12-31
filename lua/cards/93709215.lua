-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93709215, "Darkness Destroyer", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props = { "piercing" },
  }
end)
