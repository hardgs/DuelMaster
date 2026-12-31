-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58720904, "Pendransaction", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; if you have more cards in your Extra Deck than your opponent's, apply these effects in sequence, depending on the difference.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: This card gains 1000 ATK until the end of your opponent's turn.", "5+: Neither player can target this card with card effects until the end of your ", "10+: Banish 1 card your opponent controls.", "15+: Make your opponent's LP 3000." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
