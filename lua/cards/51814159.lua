-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51814159, "Raidraptor - Necro Vulture", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 \"Raidraptor\" monster, then target 1 \"Rank-Up-Magic\" Spell Card in your Graveyard; add it to your hand, also you cannot Xyz Summon for the rest of this turn, except with the effect of a \"Rank-Up-Magic\" Spell Card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "raidraptor" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "rank-up-magic" }, kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
