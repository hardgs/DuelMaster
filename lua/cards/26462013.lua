-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26462013, "Primite Dragon Nether Berzelius", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can Special Summon 1 Normal Monster from your Deck in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
