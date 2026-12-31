-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60102563, "Maji-Gire Panda", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each time a Beast-Type monster(s) on the field is destroyed, this card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
