-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59138498, "Martyr of the Sacred Beasts", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can place 1 \"Sacred Beast\" Field Spell or 1 \"Sacred Beast\" Continuous Spell/Trap from your Deck, face-up on your field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control another \"Sacred Beast\" monster: You can Special Summon 2 \"Martyr of the Sacred Beasts\" from your hand, Deck, and/or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "martyr of the sacred beasts" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's End Phase, if you have this card and a Level 10 \"Sacred Beast\" monster in your GY: You can add this card to your hand.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
