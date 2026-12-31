-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74983881, "Sweet Corn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 2: You can pay 500 Life Points; Special Summon 1 \"Maize Token\" (Plant-Type/EARTH/Level 1/ATK 0/DEF 0).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Maize", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
