-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98477480, "Barrier of the Voiceless Voice", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add 1 \"Voiceless Voice\" card or 1 \"Skull Guardian\" Ritual Monster from your Deck to your hand, except \"Barrier of the Voiceless Voice\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "voiceless voice", "skull guardian" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
