-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95589901, "Mischief of the Wolves", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply these effects in sequence.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reduce the Levels of all monsters your opponent controls by 2.", "Increase the Levels of all monsters you control by 2." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = -2, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = 2, dur = "end_turn" })
      end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card is in the GY because it was sent there this turn: You can target 1 face-up card you control; destroy it, and if you do, add this card to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
