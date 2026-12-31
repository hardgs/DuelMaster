-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34257001, "Dash Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks, it gains 1200 ATK during the Damage Step only.",
    stat = { atk = 1200 },
  }
end)
