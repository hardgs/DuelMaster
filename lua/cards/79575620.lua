card(79575620, "Injection Fairy Lily", function(c)
  c:trigger{
    event = "attack_declared", range = {"monster"}, speed = 2,
    description = "When this card battles: pay 2000 LP; it gains 3000 ATK until the end of the turn.",
    condition = function(g)
      local a = g.attack
      return a ~= nil and g:lp() > 2000 and (a.attacker == g.card or a.target == g.card)
    end,
    cost = function(g) g:damage(g.player, 2000, {reason = "cost"}) end,
    operation = function(g) g:modifyStat(g.card, {atk = 3000}, {duration = "end_turn"}) end,
  }
end)
