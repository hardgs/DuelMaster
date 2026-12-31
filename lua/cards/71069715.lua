-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71069715, "D/D Reroll", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard, then target up to 3 of your other banished \"D/D\" cards; shuffle them into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "banished", who = "me", filter = { names = { "d/d" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
