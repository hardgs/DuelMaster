-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89086647, "Okiku's Dish Count", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per Chain, when your opponent activates a card or effect: You can place Dish Counters on this card, equal to the Chain Link number of this effect. Apply this effect depending on the number of Dish Counters on this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "9 or less: Your opponent cannot target this card with card effects, also it cann", "10+: Send this card to the GY." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    description = "If this card is sent to the GY by its own effect: You can send the top 10 cards of your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 10 })
    end,
  }
end)
