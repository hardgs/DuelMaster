-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70231910, "Dark Core", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card, then target 1 face-up monster on the field; banish that target.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
