-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19832229, "Salamangreat Shrine", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can shuffle any number of \"Salamangreat\" cards from your hand into the Deck, then draw the same number of cards.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "salamangreat" } }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
