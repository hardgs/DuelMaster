card(72892473, "Card Destruction", function(c)
  c:activate{
    description = "Both players discard their hands, then draw the same number of cards.",
    condition = function(g)
      return g:canDraw(g.player, #g:hand(g.player) - 1) and g:canDraw(g.opponent, #g:hand(g.opponent))
    end,
    operation = function(g)
      local mine = #g:hand(g.player)
      local theirs = #g:hand(g.opponent)
      g:discard(g:hand(g.player))
      g:discard(g:hand(g.opponent))
      g:draw(g.player, mine)
      g:draw(g.opponent, theirs)
    end,
  }
end)
