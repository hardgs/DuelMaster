-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44649322, "The Great Mikanko Ceremony", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Mikanko\" monster from your hand, ignoring its Summoning conditions, but return it to the hand during your opponent's End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "mikanko" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish this card from your GY; send 1 \"Mikanko\" card from your Deck to the GY, except \"The Great Mikanko Ceremony\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "mikanko" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
