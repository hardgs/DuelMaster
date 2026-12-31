-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22991179, "Insect Neglect", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When your opponent's monster declares an attack: You can banish 1 Insect monster from your GY; negate the attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
