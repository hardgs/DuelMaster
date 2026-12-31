-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18720257, "The Weather Forecast", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 \"The Weather\" monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
