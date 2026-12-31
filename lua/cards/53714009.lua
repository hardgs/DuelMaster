-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53714009, "Flamvell Uruquizas", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK each time it inflicts Battle Damage to your opponent.",
    stat = { atk = 300 },
  }
end)
