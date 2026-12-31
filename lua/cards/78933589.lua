-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78933589, "Primordial Soup", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can shuffle up to 2 \"Evolsaur\" monsters from your hand into the Deck, then draw the same number of cards. You can only control 1 face-up \"Primordial Soup\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "evolsaur" }, kind = "monster" }, n = { min = 1, max = 2 } }, pos = "shuffle" })
    end,
  }
end)
