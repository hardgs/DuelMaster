-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57774843, "Judgment Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 1000 LP; destroy all other cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Send the top 4 cards of your Deck to the GY.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 4 })
    end,
  }
end)
