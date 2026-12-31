-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71930383, "Patroid", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, you can look at 1 face-down card your opponent controls, then return it to its original position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
