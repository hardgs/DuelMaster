-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83236601, "Raidraptor - Tribute Lanius", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card was Normal or Special Summoned this turn: You can send 1 \"Raidraptor\" card from your Deck to the Graveyard.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "raidraptor" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase 2, if this card destroyed an opponent's monster by battle this turn: You can add 1 \"Rank-Up-Magic\" Quick-Play Spell Card from your Deck to your hand, also you cannot Special Summon monsters for the rest of this turn, except \"Raidraptor\" monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rank-up-magic" }, kind = "spell", isQuickPlay = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
