card(32807846, "Reinforcement of the Army", function(c)
  local function pool(g)
    return g:deck(g.player, function(x) return x:isMonster() and x.race == "Warrior" and x.level <= 4 end)
  end
  c:activate{
    description = "Add 1 Level 4 or lower Warrior monster from your Deck to your hand.",
    condition = function(g) return #pool(g) > 0 end,
    operation = function(g)
      local pick = g:selectCards{ from = pool(g), title = "Add 1 Warrior (Level 4 or lower) to your hand" }
      if #pick > 0 then
        g:toHand(pick)
        g:reveal(pick)
        g:shuffle(g.player)
      end
    end,
  }
end)
