-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64325438, "Generaider Boss Room", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect in response to the activation of your \"Generaider\" card or effect: You can discard 1 card; your opponent's activated effect becomes \"each player draws 1 card\".",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
