-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25140659, "Danger! Response Team", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Danger!\" monster you control and 1 monster on the field; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "danger!" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in the GY: You can discard 1 \"Danger!\" monster; place this card on the bottom of the Deck, then draw 1 card. Response Team\" once per turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "danger!" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
