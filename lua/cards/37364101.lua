-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37364101, "Stoic Challenge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only control 1 \"Stoic Challenge\". Equip only to a face-up Xyz Monster that has Xyz Material. It gains 600 ATK for each Xyz Material attached to a monster you control, and any battle damage your opponent takes from battles involving it and their monster is doubled, but its effects cannot be a",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your opponent's End Phase: Send this card to the Graveyard.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field, destroy the equipped monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
