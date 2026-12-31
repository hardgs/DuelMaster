-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38180759, "Unformed Void", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's Main Phase: You can detach 1 Xyz Material from this card; this card gains ATK and DEF equal to the total ATK of all face-up Xyz Monsters your opponent currently controls (this is a Quick Effect).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
