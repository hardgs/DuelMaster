-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16617334, "Performapal Rain Goat", function(c)
  c:quick{
    range = { "hand" },
    speed = 3,
    description = "When a card or effect is activated that would inflict damage to you (Quick Effect): You can discard this card; make that effect damage to you 0.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During the Main Phase (Quick Effect): You can discard this card, then target 1 \"Performapal\" or \"Odd-Eyes\" card you control; this turn, it cannot be destroyed by battle or card effects.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "performapal", "odd-eyes" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
