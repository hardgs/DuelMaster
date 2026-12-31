-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46809548, "Gizmek Makami, the Ferocious Fanged Fortress", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can discard 1 monster; add 1 monster whose ATK equals its own DEF from your Deck to your hand, except \"Gizmek Makami, the Ferocious Fanged Fortress\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "banished" },
    description = "If this card in the Monster Zone is destroyed: You can shuffle 6 of your banished cards into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = {}, n = { min = 6, max = 6 } }, pos = "shuffle" })
    end,
  }
end)
