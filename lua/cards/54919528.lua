-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54919528, "K9-\u{d8}\u{d8} \"Hound\"", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or your opponent's card effects the turn it is Special Summoned.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent activates a monster effect, this card gains 500 ATK when that effect resolves.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase: You can detach 1 material from this card, then target 1 card on the field; banish it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
