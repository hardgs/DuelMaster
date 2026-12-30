card(97017120, "Giant Rat", function(c)
  c:trigger{
    event = "sent_to_grave", range = {"grave"},
    description = "If destroyed by battle: Special Summon 1 EARTH monster with 1500 or less ATK from your Deck.",
    condition = function(g)
      return g.event.card == g.card and g.event.reason == "battle" and g.event.from == "monster" and g:freeMonsterZones() > 0
    end,
    operation = function(g)
      local pool = g:deck(g.player, function(x) return x:isMonster() and x.attribute == "EARTH" and x.baseAtk <= 1500 end)
      local pick = g:selectCards{ from = pool, title = "Special Summon 1 EARTH monster (ATK 1500 or less)" }
      if #pick > 0 then
        g:specialSummon(pick[1])
        g:shuffle(g.player)
      end
    end,
  }
end)
