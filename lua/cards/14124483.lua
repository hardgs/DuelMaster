-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14124483, "Elemental HERO Honest Neos", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then target 1 \"HERO\" monster on the field; it gains 2500 ATK until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "hero" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 2500, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"HERO\" monster; this card gains ATK equal to the discarded monster's ATK until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "hero" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
