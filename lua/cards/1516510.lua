-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1516510, "Rune-Eyes Pendulum Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Fusion Summoned using a Pendulum Summoned monster(s) on the field as Fusion Material, it is unaffected by your opponent's card effects this turn.",
    props = { "indestructible_effect" },
  }
end)
