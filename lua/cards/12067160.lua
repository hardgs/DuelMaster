-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12067160, "Gorgon of Zilofthonia", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or monster effects, while this card points to no monsters.",
    props = { "indestructible_battle" },
  }
end)
