-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81769387, "Appliancer Propelion", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
end)
