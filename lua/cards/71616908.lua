-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71616908, "Gem-Knight Amethyst", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent from the field to the Graveyard: Return all Set Spell and Trap Cards on the field to the hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
