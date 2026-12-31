-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27872075, "Ghostrick Art", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute up to 2 \"Ghostrick\" monsters from your hand and/or field, and if you do, Special Summon that many \"Ghostrick\" monsters from your Deck with different names from each other, each in face-up or face-down Defense Position, also you cannot Special Summon for the rest of this turn, except DARK mon",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "ghostrick" }, kind = "monster" }, n = { min = 1, max = 2 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ghostrick" }, kind = "monster", faceUp = false, excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish this card from your GY; change 1 face-down Defense Position \"Ghostrick\" monster you control to face-up Defense Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
