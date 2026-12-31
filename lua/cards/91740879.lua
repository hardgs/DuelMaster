-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91740879, "Cauldron of the Old Man", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Place 1 counter on it.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Place 1 counter on this card.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects; \u{25cf} Gain 500 LP for each counter on this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Inflict 300 damage to your opponent for each counter on this card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 300, who = "opponent" })
      end
    end,
  }
end)
