-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45644898, "Master with Eyes of Blue", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can target 1 Level 1 LIGHT Tuner in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "LIGHT", level = 1, isTuner = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can shuffle this card from your GY into the Deck, then target 1 Effect Monster you control; send it to the GY, and if you do, Special Summon 1 \"Blue-Eyes\" monster from your GY, other than the sent monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "blue-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
