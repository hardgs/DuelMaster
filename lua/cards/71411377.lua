-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71411377, "Queen's Bodyguard", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Allure Queen\" monsters on your side of the field cannot be selected as an attack target.",
  }
end)
