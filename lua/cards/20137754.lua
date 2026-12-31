-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20137754, "Duza the Meteor Cubic Vessel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 \"Cubic\" card from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "cubic" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster was sent to your Graveyard this turn while this card was face-up on the field: You can make this card gain 200 ATK for each monster with a different name in your Graveyard, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
