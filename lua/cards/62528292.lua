-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62528292, "Ancient Warriors Saga - East-by-South Winds", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You must send this card to the GY during your 2nd Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: Toss a coin and if the result is heads, send this card to the GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is sent from the Spell & Trap Zone to the GY: You can activate this effect; this turn, your opponent cannot activate cards or effects in response to the activation of your \"Ancient Warriors\" cards and effects, also until the end of the turn, all \"Ancient Warriors\" Effect Monsters you cu",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card declares an attack: You can destroy 1 card your opponent controls" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
