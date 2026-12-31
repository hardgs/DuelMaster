-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2980764, "Consecrated Light", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a DARK monster, also you take no battle damage from that battle.",
    props = { "indestructible_battle" },
  }
end)
