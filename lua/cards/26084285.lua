-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26084285, "Gravekeeper's Watcher", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when your opponent activates a Spell/Trap Card or monster effect that could make them discard when it resolves: You can send this card from your hand to the Graveyard; negate the activation, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
