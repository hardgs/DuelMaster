-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52077741, "Obnoxious Celtic Guard", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster that has 1900 or more ATK.",
    props = { "indestructible_battle" },
  }
end)
