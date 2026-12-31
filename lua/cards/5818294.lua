-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5818294, "Bujingi Turtle", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "when a card or effect is activated that targets a \"Bujin\" monster you control (except during the Damage Step): You can banish this card from your Graveyard; negate that effect.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
