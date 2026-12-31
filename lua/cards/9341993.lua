-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9341993, "Adamancipator Relief", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute any number of \"Adamancipator\" monsters, then target cards on the field equal to that number +1; destroy them.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "adamancipator" }, kind = "monster" } }) == false then return false end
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
