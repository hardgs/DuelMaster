card(31560081, "Magician of Faith", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Add 1 Spell from your Graveyard to your hand.",
    condition = function(g) return g.event.card == g.card end,
    target = function(g)
      local t = g:selectTargets{ from = g:grave(g.player, function(x) return x:isSpell() end), title = "Select 1 Spell to add to your hand" }
      return #t > 0
    end,
    operation = function(g) g:toHand(g.targets) end,
  }
end)
