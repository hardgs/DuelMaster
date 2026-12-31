-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5373478, "Cyber Dragon Zwei", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks an opponent's monster, it gains 300 ATK during the Damage Step only.",
    stat = { atk = 300 },
  }
end)
