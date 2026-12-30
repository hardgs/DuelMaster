card(19523799, "Ookazi", function(c)
  c:activate{
    description = "Inflict 800 damage to your opponent.",
    operation = function(g) g:damage(g.opponent, 800) end,
  }
end)
