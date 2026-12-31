-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80604092, "Ultimate Offering", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    description = "During your Main Phase or your opponent's Battle Phase: You can pay 500 Life Points; immediately after this effect resolves, Normal Summon/Set 1 monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
