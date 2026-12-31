-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38669664, "Materiactor Meltdown", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can excavate the top 6 cards of your Deck, and if you do, you can add 1 excavated \"Materiactor\" card to your hand, also place the rest on top of the Deck in any order, then you can add 1 card attached to a Rank 3 Xyz Monster you control to the hand. If your Xyz Monster ac",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
