-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28189908, "T.G. Limiter Removal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Discard 1 card; add 2 \"T.G.\" monsters with different names from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "t.g." }, kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 1 \"T.G.\" monster in your GY; shuffle it into the Deck, or if you control a Machine \"T.G.\" monster, you can add it to your hand instead. Limiter Removal\" effect per turn, and only once that turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "t.g." }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
