-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63251695, "Dinomist Rex", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Once, while this card is in your Pendulum Zone, you can negate an activated card effect that targets another \"Dinomist\" card(s) you control, then destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card attacks, at the end of the Damage Step: You can Tribute 1 other \"Dinomist\" monster, then activate 1 of these effects; \u{25cf} This card can attack an opponent's monster again in a row, and if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "dinomist" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Shuffle 1 card from your opponent's hand (at random) or their side of the field " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
      end
    end,
  }
end)
