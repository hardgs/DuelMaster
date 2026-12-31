-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69031175, "Blackwing Armor Master", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, and you take no battle damage from attacks involving this card.",
    props = { "indestructible_battle" },
  }
end)
