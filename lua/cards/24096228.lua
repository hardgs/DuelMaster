-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24096228, "Double Spell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 Spell Card, then target 1 Spell Card in your opponent's Graveyard; place that target in the appropriate Zone on your side of the field, and as this card's effect resolution, follow its card text as if you had used it yourself.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "spell" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
