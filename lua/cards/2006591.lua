-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2006591, "Sinful Spoils Awakening", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If your opponent controls 3 or more monsters and you control a Level 5 or higher Illusion monster: Target up to 3 cards your opponent controls; return them to the hand. If you control a Level 5 or higher Illusion monster and this card is in your GY: You can Set this card, but banish it when it leave",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
