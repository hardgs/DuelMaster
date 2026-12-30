card(53582587, "Torrential Tribute", function(c)
  c:trigger{
    event = "summoned", range = {"set"}, speed = 2,
    description = "When a monster is summoned: destroy all monsters on the field.",
    operation = function(g) g:destroy(g:cards{player = "both", location = "monster"}) end,
  }
end)
