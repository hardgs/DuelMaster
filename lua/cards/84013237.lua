-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84013237, "Number 39: Utopia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When a monster declares an attack: You can detach 1 material from this card; negate the attack.",
    condition = function(g) return (g.attack ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is targeted for an attack, while it has no material: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
