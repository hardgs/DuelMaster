-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89571015, "Storm Cipher", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by monster effects activated in the Extra Monster Zone.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with monsters in the Extra Monster Zone.",
    props = { "indestructible_battle" },
  }
end)
