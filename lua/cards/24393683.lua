-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24393683, "Gunkan Suship Daily Special", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "If this card is in your GY, except the turn it was sent there: You can banish this card, then target 3 \"Gunkan\" monsters in your GY; shuffle them into the Deck, then draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gunkan" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
