-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18114794, "Summon Breaker", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During Main Phase 1, if the turn player successfully conducts their third Summon of a monster(s) this turn: It becomes the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
