card(34124316, "Cyber Jar", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Destroy all monsters. Each player excavates 5 cards; Level 4 or lower monsters are Special Summoned, the rest go to the hand.",
    condition = function(g) return g.event.card == g.card end,
    operation = function(g)
      g:destroy(g:cards{player = "both", location = "monster"})
      for _, p in ipairs({g.player, g.opponent}) do
        local top = g:deckTop(p, 5)
        g:reveal(top)
        for _, found in ipairs(top) do
          if found:isMonster() and found.level <= 4 and g:freeMonsterZones(p) > 0 then
            g:specialSummon(found, {player = p, position = "attack"})
          else
            g:toHand(found)
          end
        end
      end
    end,
  }
end)
