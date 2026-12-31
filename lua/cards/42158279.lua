-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42158279, "Dogmatikaturgy", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is in your GY: You can banish this card, then target 2 \"Dogmatika\" monsters with different Levels in your GY; add 1 of them to your hand, and place the other on the bottom of your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dogmatika" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
