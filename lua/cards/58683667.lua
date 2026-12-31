-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58683667, "Lethargisaurus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned in Attack Position: Change it to Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "This Defense Position card gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change all face-up monsters on the field to Defense Position.", "Neither player can activate cards or effects in response to the activation of th", "Once per turn, during the End Phase: Each player gains 500 LP for each Defense P" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
      if opt == 2 then
        kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      end
    end,
  }
end)
