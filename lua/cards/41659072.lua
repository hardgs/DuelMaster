-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41659072, "Judgment, the Dragon of Heaven", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you have 4 or more Tuners with different names in your GY and control this Synchro Summoned card: You can pay half your LP; destroy all other cards on the field, also, you cannot Special Summon monsters for the rest of this turn, except Dragon monsters.",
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
    description = "during your End Phase: Banish 4 cards from the top of your Deck.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 4, max = 4 } } })
    end,
  }
end)
