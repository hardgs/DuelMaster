-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65192027, "Dark Armed Dragon", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish 1 DARK monster from your GY, then target 1 card on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
