card(22359980, "Mirror Wall", function(c)
  c:activate{ range = {"set"}, speed = 2, description = "Halve the ATK of all monsters your opponent controls." }
  c:continuous{
    range = {"spell"},
    description = "Halve the ATK of all monsters your opponent controls.",
    stat = { atk = function(g, t) return -(t.baseAtk // 2) end },
    appliesTo = function(g, t) return t.controller ~= g.player and t.location == "monster" and t.faceUp end,
  }
  c:trigger{
    event = "phase_start", range = {"spell"}, mandatory = true,
    description = "During your End Phase, pay 2000 LP or destroy this card.",
    condition = function(g) return g.event.phase == "end" and g.event.player == g.player end,
    operation = function(g)
      if g:lp() > 2000 and g:confirm(g.player, "Pay 2000 LP to keep Mirror Wall?") then
        g:damage(g.player, 2000, {reason = "cost"})
      else
        g:destroy(g.card)
      end
    end,
  }
end)
