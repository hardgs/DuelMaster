-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90807199, "Danger! Thunderbird!", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; your opponent randomly chooses 1 card from your entire hand, then you discard the chosen card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "me", random = true, n = 1 })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Thunderbird!\" from your hand, and if you do, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is discarded: You can target 1 Set card your opponent controls; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
