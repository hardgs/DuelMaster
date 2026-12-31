-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39765958, "Hot Red Dragon Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can destroy all other face-up Attack Position monsters on the field.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
