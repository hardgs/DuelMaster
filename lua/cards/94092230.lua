-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94092230, "Steelswarm Hercules", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay half your Life Points; destroy all other cards on the field.",
    cost = function(g)
      if kit.pay(g, { op = "payLpHalf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
