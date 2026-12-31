-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72318602, "Red Gardna", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when your opponent activates a card or effect while you control a \"Red Dragon Archfiend\" monster: You can send this card from your hand to the Graveyard; this turn, monsters you control cannot be destroyed by your opponent's card effects.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
