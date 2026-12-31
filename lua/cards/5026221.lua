-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5026221, "Stellarnova Wave", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase or your opponent's Battle Phase: You can Special Summon 1 \"tellarknight\" monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "tellarknight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
