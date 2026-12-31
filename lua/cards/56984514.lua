-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56984514, "Golden Land Forever!", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card, or monster effect, is activated, while you control an \"Eldlich\" monster: Tribute 1 Zombie monster; negate the activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Zombie", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
