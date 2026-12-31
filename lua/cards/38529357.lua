-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38529357, "The Agent of Life - Neptune", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; Special Summon 1 \"The Agent\" monster from your hand or GY, except \"The Agent of Life - Neptune\", or, if \"The Sanctuary in the Sky\" is on the field or in either GY, you can Special Summon 1 \"Hyperion\" monster instead.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "the agent" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can add 1 \"The Sanctuary in the Sky\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the sanctuary in the sky" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
