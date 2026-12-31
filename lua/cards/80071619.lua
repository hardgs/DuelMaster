-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80071619, "R.B. Shepherd's Crook", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can Set 1 \"R.B.\" Trap from your Deck or GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your opponent's Main Phase (Quick Effect): You can target 3 Level 3 or higher \"R.B.\" monsters in your GY; place 2 on the bottom of the Deck in any order, and if you do, Special Summon the other in Defense Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "r.b." }, kind = "monster", levelMin = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 2, max = 2 } }, pos = "bottom" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
