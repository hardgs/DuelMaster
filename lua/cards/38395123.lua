-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38395123, "Ojamatch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 \"Ojama\" card from your hand or face-up from your field to the GY; add to your hand, 1 \"Ojama\" monster with a different name and 1 \"Armed Dragon\" monster from your Deck and/or GY, then, immediately after this effect resolves, you can Normal Summon 1 of those monsters.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "ojama" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    description = "During your Main Phase: You can banish this card from your GY, then target 3 of your banished \"Ojama\" monsters; shuffle them into the Deck, then draw 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ojama" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
