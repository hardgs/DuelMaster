card(95178994, "Giant Germ", function(c)
  c:trigger{
    event = "sent_to_grave", range = {"grave"},
    description = "If destroyed by battle: inflict 500 damage to your opponent, then Special Summon any number of Giant Germ from your Deck.",
    condition = function(g)
      return g.event.card == g.card and g.event.reason == "battle" and g.event.from == "monster"
    end,
    operation = function(g)
      g:damage(g.opponent, 500)
      for _, m in ipairs(g:deck(g.player, function(x) return x.name == "Giant Germ" end)) do
        if g:freeMonsterZones() > 0 then g:specialSummon(m) end
      end
      g:shuffle(g.player)
    end,
  }
end)
