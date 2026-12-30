card(13945283, "Wall of Illusion", function(c)
  c:trigger{
    event = "battle_end", range = {"monster"}, mandatory = true,
    description = "If this card is attacked by a monster: return that monster to the hand after damage calculation.",
    condition = function(g)
      local e = g.event
      return e.target == g.card and e.attacker.onField
    end,
    operation = function(g) g:toHand(g.event.attacker) end,
  }
end)
