-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35380371, "Frozen Domain of the Ice Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects in response to the activation of your \"Ice Barrier\" monster effects. If a monster(s) is Special Summoned from the Extra Deck (except during the Damage Step): You can return to the hand or shuffle into the Deck, 1 \"Ice Barrier\" monster you control, then ",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Reveal 3 \"Ice Barrier\" monsters with different names in your Extra Deck or destroy this card.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
