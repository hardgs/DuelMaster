-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38745520, "Dracoback, the Rideable Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a monster you control. You can only control 1 \"Dracoback, the Rideable Dragon\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While this card is equipped to a non-Effect Monster: You can target 1 card your opponent controls; return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY: You can target 1 \"Adventurer Token\" you control; equip this card to that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "adventurer token" }, isToken = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
