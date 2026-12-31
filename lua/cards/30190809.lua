-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30190809, "Gear Golem the Moving Fortress", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can pay 800 Life Points; this card can attack your opponent directly this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
