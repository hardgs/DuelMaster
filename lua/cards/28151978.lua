-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28151978, "Speedroid Dominobutterfly", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 WIND monster, then target 1 of your banished WIND monsters; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { attribute = "WIND", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card, Special Summoned from the Extra Deck, is used as a Material for a Synchro Summon, banish it.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
