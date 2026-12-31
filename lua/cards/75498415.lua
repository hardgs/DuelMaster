-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75498415, "Blackwing - Sirocco the Dawn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can target 1 \"Blackwing\" monster you control; until the end of this turn, it gains ATK equal to the total ATK of all \"Blackwing\" monsters currently on the field, except itself.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "blackwing" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "target", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "both", where = "monster", filter = { names = { "blackwing" }, kind = "monster" } }, key = "atk", dur = "end_turn" })
    end,
  }
end)
