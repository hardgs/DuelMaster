-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44729197, "Steamroid", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks an opponent's monster, this card gains 500 ATK during the Damage Step only.",
    stat = { atk = 500 },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card is attacked by an opponent's monster, this card loses 500 ATK during the Damage Step only.",
    stat = { atk = -500 },
  }
end)
