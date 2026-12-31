-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20374351, "Laval Stennon", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "When this card is Synchro Summoned: Send 1 card from your hand to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "when this card is targeted by a card effect: You can banish 1 \"Laval\" monster from your Graveyard; negate the activation, and if you do, destroy the targeting card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
