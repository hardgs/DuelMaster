card(70342110, "Dimensional Prison", function(c)
  c:trigger{
    event = "attack_declared", range = {"set"}, speed = 2,
    description = "When your opponent's monster declares an attack: banish that monster.",
    condition = function(g) return g.attack ~= nil and g.attack.player ~= g.player end,
    operation = function(g) g:banish(g.attack.attacker) end,
  }
end)
