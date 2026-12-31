-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96789758, "Aromage Jasmine", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, while your LP are higher than your opponent's, you can Normal Summon 1 Plant monster in addition to your Normal Summon/Set, except \"Aromage Jasmine\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only gain this effect once per turn.) Once per turn, if you gain LP: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
