-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62592805, "Epurrely Noir", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card, then target 1 card your opponent controls, or up to 2 if this card has \"Purrely Sleepy Memory\" as material; return that card(s) to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "field", who = "opponent", filter = { names = { "purrely sleepy memory" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Up to thrice per turn, when you activate a \"Purrely\" Quick-Play Spell Card (Quick Effect): You can attach that card on the field to this card as material, then you can Set 1 \"Purrely\" Trap directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "purrely" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
