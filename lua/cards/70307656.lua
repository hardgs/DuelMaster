-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70307656, "Mucus Yolk", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent's Life Points directly.",
    props = { "direct_attack" },
  }
end)
