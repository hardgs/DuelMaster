card(98299011, "Gift of The Mystical Elf", function(c)
  c:activate{
    range = {"set"}, speed = 2,
    description = "Gain 300 LP for each monster on the field.",
    condition = function(g) return #g:cards{player = "both", location = "monster"} > 0 end,
    operation = function(g)
      g:heal(g.player, 300 * #g:cards{player = "both", location = "monster"})
    end,
  }
end)
