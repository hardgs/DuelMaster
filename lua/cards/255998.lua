-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(255998, "Rapid Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase 1, you can activate this card's effect.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
