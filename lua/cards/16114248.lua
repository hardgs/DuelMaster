-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16114248, "Pair Cycroid", function(c)
  c:continuous{
    range = { "monster" },
    description = "2 Machine-Type monsters with the same name\nThis card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
