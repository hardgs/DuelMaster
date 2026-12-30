card(31305911, "Marshmallon", function(c)
  -- cannot be destroyed by battle
  c:continuous{ range = {"monster"}, props = {"indestructible_battle"} }
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "If attacked while face-down and flipped: inflict 1000 damage to the attacker's controller.",
    condition = function(g)
      return g.event.card == g.card and type(g.event.by) == "table"
    end,
    operation = function(g) g:damage(g.event.by.controller, 1000) end,
  }
end)
