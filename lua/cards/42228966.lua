-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42228966, "Battlefield Tragedy", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase 2, if no monsters battled each other this turn: You can discard 1 card; Set 1 \"Battlefield Tragedy\" directly from your Deck to your Spell & Trap Zone.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "battlefield tragedy" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
