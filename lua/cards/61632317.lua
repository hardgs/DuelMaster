-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61632317, "Sinister Sprocket", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard for the Synchro Summon of a DARK Synchro Monster, you can destroy 1 face-up Spell or Trap Card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
