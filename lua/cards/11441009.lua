-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11441009, "P.U.N.K. JAM FEVER!", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can pay 600 LP, then detach 1 material from this card; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When another monster's effect is activated and you have a Level 3 Psychic monster in your GY (Quick Effect): You can detach 1 material from this card; negate the activation, and if you do, destroy that monster.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
