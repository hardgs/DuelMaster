-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17020474, "Ashtraja Susanoo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can banish any number of Traps from your GY; banish that many cards from the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can target up to 2 \"Ashtra\" monsters and/or \"Ashtra\" Traps in your GY and/or banishment; add to your hand or Set each card, then if you targeted 2 cards, return this card to the Extra Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = { "grave", "banished" }, who = "me", filter = { names = { "ashtra" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
