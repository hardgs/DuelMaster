card(3819470, "Seven Tools of the Bandit", function(c)
  c:activate{
    range = {"set"}, speed = 3,
    description = "Pay 1000 LP: negate the activation of a Trap Card and destroy it.",
    condition = function(g)
      local l = g.chainLink
      return l ~= nil and l.player ~= g.player and l.card:isTrap() and g:lp() > 1000
    end,
    cost = function(g) g:damage(g.player, 1000, {reason = "cost"}) end,
    operation = function(g) g:negate(g.chainLink, {destroy = true}) end,
  }
end)
