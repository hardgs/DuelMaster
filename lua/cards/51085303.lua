-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51085303, "Elemental HERO Poison Rose", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each time this card inflicts Battle Damage to your opponent: It gains 200 ATK and loses 200 DEF.",
    stat = { atk = 200 },
  }
end)
