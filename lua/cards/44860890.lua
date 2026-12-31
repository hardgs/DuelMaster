-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44860890, "Brotherhood of the Fire Fist - Raven", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can Set 1 \"Fire Formation\" Spell directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
