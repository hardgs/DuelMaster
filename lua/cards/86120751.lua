-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86120751, "Aleister the Invoker", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can send this card from your hand to the GY, then target 1 Fusion Monster you control; it gains 1000 ATK/DEF until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned or flipped face-up: You can add 1 \"Invocation\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "invocation" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
