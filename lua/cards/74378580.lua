-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74378580, "GMX Lab #5", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects when you Normal or Special Summon a \"GMX\" monster(s).",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gmx" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Set 1 \"GMX\" Spell/Trap from your Deck, except \"GMX Lab #5\", then place 1 card from your hand on top of the Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gmx" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
