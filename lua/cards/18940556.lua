-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18940556, "Ultimate Conductor Tyranno", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during either player's Main Phase: You can destroy 1 monster in your hand or field, and if you do, change all face-up monsters your opponent controls to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card attacks a Defense Position monster: You can inflict 1000 damage to your opponent, and if you do, send that Defense Position monster to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
