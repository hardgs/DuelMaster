-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54629413, "Guerilla Kite", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the Graveyard: Inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
