card(58551308, "Spear Cretin", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Each player may Special Summon 1 monster from their Graveyard.",
    condition = function(g) return g.event.card == g.card end,
    operation = function(g)
      for _, p in ipairs({g.player, g.opponent}) do
        local pool = g:grave(p, function(x) return x:isMonster() end)
        if #pool > 0 and g:freeMonsterZones(p) > 0 then
          if g:confirm(p, "Special Summon 1 monster from your Graveyard?") then
            local pick = g:selectCards{ player = p, from = pool, title = "Select 1 monster to Special Summon" }
            if #pick > 0 then g:specialSummon(pick[1], {player = p}) end
          end
        end
      end
    end,
  }
end)
