-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94538053, "Max Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks an opponent's monster, this card gains 400 ATK during the Damage Step only.",
    stat = { atk = 400 },
  }
end)
