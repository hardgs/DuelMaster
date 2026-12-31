-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32353566, "Witchcrafter Walpurgis", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add 1 \"Witchcrafter\" monster from your Deck to your hand, then discard 1 card. During your turn, if a \"Witchcrafter\" monster you control would discard to activate an effect, you can send 1 \"Witchcrafter\" Spell/Trap from your Deck to the GY instead, except \"Witchcrafte",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "witchcrafter" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "witchcrafter" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
