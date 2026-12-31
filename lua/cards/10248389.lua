-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10248389, "Cyber Blader", function(c)
  c:continuous{
    range = { "monster" },
    description = "While your opponent controls only 1 monster, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
