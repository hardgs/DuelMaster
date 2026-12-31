-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17943271, "Mementotlan Goblin", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if you control \"Mementoal Tecuhtlica - Combined Creation\" (Quick Effect): You can discard this card; for the rest of this turn, your opponent cannot target \"Memento\" monsters you control with card effects.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can destroy 1 \"Memento\" monster you control, and if you do, send up to 2 \"Memento\" cards with different names from each other from your Deck to the GY, except \"Mementotlan Goblin\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "memento" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "memento" }, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
