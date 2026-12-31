-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96661780, "Riryoku Guardian", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your LP are lower than your opponent's: Target 1 monster you control with \"Gate Guardian\" in its original name; halve your opponent's LP, then that monster gains ATK equal to your opponent's LP.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gate guardian" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 of your \"Sanga of the Thunder\", \"Kazejin\", or \"Suijin\" that is banished or in your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
