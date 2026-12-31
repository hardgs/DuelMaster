-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43436049, "Junk Breaker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, if this card was Normal Summoned this turn: You can Tribute this card; all face-up monsters on the field have their effects negated until the end of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
