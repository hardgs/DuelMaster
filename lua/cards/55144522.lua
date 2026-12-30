card(55144522, "Pot of Greed", function(c)
  c:activate{
    description = "Draw 2 cards.",
    condition = function(g) return g:canDraw(g.player, 2) end,
    operation = function(g) g:draw(g.player, 2) end,
  }
end)
