-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35772782, "Number 67: Pair-a-Dice Smasher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can detach 2 materials from this card; each player rolls a six-sided die twice.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if either player rolls a six-sided die (or dice) while this card has material, you can treat one of the results as 7.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
