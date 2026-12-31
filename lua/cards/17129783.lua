-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17129783, "Constellar Leonis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can Normal Summon 1 \"Constellar\" monster in addition to your Normal Summon/Set.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
