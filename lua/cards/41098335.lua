-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41098335, "Ape Fighter", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: This card gains 300 ATK.",
    stat = { atk = 300 },
  }
end)
