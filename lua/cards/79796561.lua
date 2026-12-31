-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79796561, "Synchro Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1, you can select 1 face-up Synchro Monster you control.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Remove that face-up Synchro Monster you control from play and inflict 600 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
