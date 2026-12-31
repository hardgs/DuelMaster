-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80893872, "Royal Penguins Garden", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Penguin\" card from your Deck to your hand, except \"Royal Penguins Garden\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "penguin" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can decrease the Level of 1 \"Penguin\" monster in your hand or face-up field by 1 (until the end of this turn), then discard 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
