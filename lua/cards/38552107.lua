-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38552107, "Horn of Light", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent from the field to the Graveyard, if you pay 500 Life Points, this card returns to the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
