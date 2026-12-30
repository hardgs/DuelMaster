card(12607053, "Waboku", function(c)
  c:trigger{
    event = "attack_declared", range = {"set"}, speed = 2,
    description = "When your opponent's monster declares an attack: you take no battle damage and your monsters cannot be destroyed by battle this turn.",
    condition = function(g) return g.attack ~= nil and g.attack.player ~= g.player end,
    operation = function(g)
      g:noBattleDamage(g.player)
      for _, m in ipairs(g:monsters(g.player)) do
        g:addProp(m, "indestructible_battle", {duration = "end_turn"})
      end
    end,
  }
end)
