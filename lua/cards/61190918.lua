-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61190918, "Toon Buster Blader", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
