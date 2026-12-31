-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80993256, "Ashura King", function(c)
  c:continuous{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles: It gains 200 ATK.",
    stat = { atk = 200 },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When another monster's effect is activated (Quick Effect): You can detach 1 material from this card; negate the activation, and if you do, destroy that card.",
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
