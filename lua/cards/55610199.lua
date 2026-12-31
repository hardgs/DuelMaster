-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55610199, "Gem-Knight Lady Rose Diamond", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "During your turn, when your opponent activates a monster effect (Quick Effect): You can banish 1 \"Gem-Knight\" card from your GY, then target 1 face-up card your opponent controls; destroy it.",
    condition = function(g) return g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "gem-knight" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
