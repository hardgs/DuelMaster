card(77414722, "Magic Jammer", function(c)
  c:activate{
    range = {"set"}, speed = 3,
    description = "Discard 1 card: negate the activation of a Spell Card and destroy it.",
    condition = function(g)
      local l = g.chainLink
      return l ~= nil and l.player ~= g.player and l.card:isSpell() and #g:hand(g.player) > 0
    end,
    cost = function(g)
      local d = g:selectCards{ from = g:hand(g.player), title = "Discard 1 card" }
      if #d == 0 then return false end
      g:discard(d, {reason = "cost"})
    end,
    operation = function(g) g:negate(g.chainLink, {destroy = true}) end,
  }
end)
