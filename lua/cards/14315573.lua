card(14315573, "Negate Attack", function(c)
  c:trigger{
    event = "attack_declared", range = {"set"}, speed = 3,
    description = "When your opponent's monster declares an attack: negate the attack.",
    condition = function(g) return g.attack ~= nil and g.attack.player ~= g.player end,
    operation = function(g) g:negateAttack() end,
  }
end)
