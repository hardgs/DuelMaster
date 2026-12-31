-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34267821, "Artifact Lancea", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can Tribute this card from your hand or face-up field; neither player can banish cards for the rest of this turn.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
