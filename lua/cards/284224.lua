-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(284224, "Dual Avatar - Empowered Mitsu-Jaku", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can return all Spells and Traps your opponent controls to the hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster effect is activated on your opponent's field while you control 2 or more Fusion Monsters (Quick Effect): You can destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
