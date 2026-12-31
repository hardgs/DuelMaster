-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9910360, "D.3.S. Frog", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each \"Treeborn Frog\" in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "treeborn frog" } } }, g) end },
  }
end)
