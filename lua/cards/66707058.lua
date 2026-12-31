-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66707058, "Goblin Black Ops", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
