-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95621257, "Flamvell Magician", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control an \"Ally of Justice\" monster(s), this card gains 400 ATK.",
    stat = { atk = 400 },
  }
end)
