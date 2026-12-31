-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85059922, "Master of Chaos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can target 1 LIGHT or DARK monster in your GY; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 LIGHT and 1 DARK monster; banish all monsters your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Fusion Summoned card is destroyed by battle or card effect: You can target 1 Spell in your GY; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
