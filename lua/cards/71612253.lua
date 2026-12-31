-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71612253, "D/D/D Marksman King Tell", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can also Xyz Summon this card by using a Rank 4 \"D/D/D\" Xyz Monster you control as the Xyz Material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d/d" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(Xyz Materials attached to that monster also become Xyz Materials on this card.) Once per turn, during either player's turn, if you took any effect damage this turn: You can detach 1 Xyz Material from this card, then target 1 face-up monster on the field; it loses 1000 ATK and DEF, and if it does, i",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the Graveyard: You can send 1 \"D/D\" or \"Dark Contract\" card from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "d/d", "dark contract" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
