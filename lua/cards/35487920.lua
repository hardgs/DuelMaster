-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35487920, "Live\u{2606}Twin Channel", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster declares an attack: You can Tribute 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster; negate that attack.",
    condition = function(g) return (g.attack ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ki-sikil", "lil-la" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can target 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster in your GY; shuffle it into the Deck, or, if you control no monsters, you can add it to your hand instead.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ki-sikil", "lil-la" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
