-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54913680, "Six Scrolls of the Samurai", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 2 face-up \"Six Samurai\" monsters. Special Summon 1 \"Great Shogun Shien\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "six samurai" }, kind = "monster", faceUp = true }, n = { min = 1, max = 2 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "great shogun shien" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
