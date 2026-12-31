-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86308219, "Harpie Lady Phoenix Formation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 3 or more \"Harpie Lady\" and/or \"Harpie Lady Sisters\": Target as many monsters your opponent controls as possible, but not more than the total number of \"Harpie Lady\" and \"Harpie Lady Sisters\" you control; destroy those targets, and if you do, inflict damage to your opponent equal to t",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "harpie lady", "harpie lady sisters" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
