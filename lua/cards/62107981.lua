-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62107981, "Elemental HERO Knospe", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each time this card inflicts Battle Damage to your opponent: It gains 100 ATK and loses 100 DEF.",
    stat = { atk = 100 },
  }
  c:continuous{
    range = { "monster" },
    description = "While you control another face-up \"Elemental HERO\" monster, your opponent cannot target this card for an attack, and this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
