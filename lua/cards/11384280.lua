card(11384280, "Cannon Soldier", function(c)
  c:ignition{
    range = {"monster"},
    description = "Tribute 1 monster: inflict 500 damage to your opponent.",
    condition = function(g) return #g:monsters(g.player) > 0 end,
    cost = function(g)
      local t = g:selectCards{ from = g:monsters(g.player), title = "Select 1 monster to Tribute" }
      if #t == 0 then return false end
      g:sendToGrave(t, {reason = "cost"})
    end,
    operation = function(g) g:damage(g.opponent, 500) end,
  }
end)
