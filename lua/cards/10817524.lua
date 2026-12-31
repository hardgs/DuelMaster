-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10817524, "First of the Dragons", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle, except by battle with a Normal Monster, and is unaffected by other monsters' effects.",
    props = { "indestructible_battle" },
  }
end)
