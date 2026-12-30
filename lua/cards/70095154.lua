card(70095154, "Cyber Dragon", function(c)
  c:ignition{
    range = {"hand"},
    description = "If your opponent controls a monster and you control none: Special Summon this card from your hand.",
    condition = function(g)
      return #g:monsters(g.opponent) > 0 and #g:monsters(g.player) == 0 and g:freeMonsterZones() > 0
    end,
    operation = function(g) g:specialSummon(g.card) end,
  }
end)
