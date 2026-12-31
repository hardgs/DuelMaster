-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58518520, "Clear Effector", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard as a Synchro Material: Draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "A Synchro Monster that used this card as a Synchro Material cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isSynchro = true }, t, g) end,
  }
end)
