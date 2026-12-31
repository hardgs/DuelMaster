-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24137081, "Drill Barnacle", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:continuous{
    range = { "monster" },
    description = "Each time this card inflicts Battle Damage to your opponent by a direct attack: This card gains 1000 ATK.",
    stat = { atk = 1000 },
  }
end)
