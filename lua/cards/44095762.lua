card(44095762, "Mirror Force", function(c)
  c:trigger{
    event = "attack_declared", range = {"set"}, speed = 2,
    description = "When your opponent's monster declares an attack: destroy all your opponent's Attack Position monsters.",
    condition = function(g) return g.attack ~= nil and g.attack.player ~= g.player end,
    operation = function(g)
      g:destroy(g:monsters(g.opponent, function(x) return x.position == "attack" end))
    end,
  }
end)
