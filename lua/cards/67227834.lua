-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67227834, "Magic Formula", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to \"Dark Magician\" or \"Dark Magician Girl\". It gains 700 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent from the field to the GY: Gain 1000 LP.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
