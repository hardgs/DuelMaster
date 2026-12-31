-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35606858, "Masterking Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase, pay 500 LP or destroy this card.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Once per Chain, if you pay LP (except during the Damage Step): You can send 1 Fiend monster from your Deck to the GY with ATK or DEF equal to the amount paid.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Add it to your hand.", "2, 3, 4, 5: Shuffle into the Deck.", "6: Special Summon it." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
