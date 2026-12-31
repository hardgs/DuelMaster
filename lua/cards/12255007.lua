-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12255007, "Performapal Fireflux", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can Tribute 1 \"Performapal\" monster; negate the attack, then end the Battle Phase.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "performapal" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
