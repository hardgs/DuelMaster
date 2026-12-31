-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17427333, "E.M.R.", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Machine monster, then target 1 card on the field for every 1000 original ATK of the Tributed monster; destroy those cards.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Machine", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
