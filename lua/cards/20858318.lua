-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20858318, "Dark Scorpion Combination", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During this turn, any of these 5 cards can attack your opponent's Life Points directly. In that case, the Battle Damage inflicted to your opponent by each of those cards becomes 400 points.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
