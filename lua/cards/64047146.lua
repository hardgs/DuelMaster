-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64047146, "Horn of the Unicorn", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 700 ATK and DEF.",
    stat = { atk = 700, def = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent from the field to the Graveyard: Return it to the top of the Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
