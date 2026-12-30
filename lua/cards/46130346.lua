card(46130346, "Hinotama", function(c)
  c:activate{
    description = "Inflict 500 damage to your opponent.",
    operation = function(g) g:damage(g.opponent, 500) end,
  }
end)
