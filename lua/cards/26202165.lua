card(26202165, "Sangan", function(c)
  c:trigger{
    event = "sent_to_grave", range = {"grave"},
    description = "If sent from the field to the Graveyard: add 1 monster with 1500 or less ATK from your Deck to your hand.",
    condition = function(g) return g.event.card == g.card and g.event.from == "monster" end,
    operation = function(g)
      local pool = g:deck(g.player, function(x) return x:isMonster() and x.baseAtk <= 1500 end)
      local pick = g:selectCards{ from = pool, title = "Add 1 monster with 1500 or less ATK to your hand" }
      if #pick > 0 then
        g:toHand(pick)
        g:reveal(pick)
        g:shuffle(g.player)
      end
    end,
  }
end)
