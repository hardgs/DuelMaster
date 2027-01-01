-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77506119, "Thunder Unicorn", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, you can select 1 face-up monster your opponent controls.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
