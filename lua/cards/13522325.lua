-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13522325, "Spirit of Flames", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK during your Battle Phase only.",
    stat = { atk = 300 },
  }
end)
