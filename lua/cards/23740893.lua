-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23740893, "Yosenju Kodam", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card, then target 1 \"Yosen Training Grounds\" you control; place 3 Yosen Counters on it.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "yosen training grounds" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Yosen", n = 3, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your Graveyard; you can Normal Summon 1 \"Yosenju\" monster during your Main Phase this turn, in addition to your Normal Summon/Set.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
