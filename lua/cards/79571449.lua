card(79571449, "Graceful Charity", function(c)
  c:activate{
    description = "Draw 3 cards, then discard 2 cards.",
    condition = function(g) return g:canDraw(g.player, 3) end,
    operation = function(g)
      g:draw(g.player, 3)
      local d = g:selectCards{ from = g:hand(g.player), min = 2, max = 2, title = "Discard 2 cards" }
      g:discard(d)
    end,
  }
end)
