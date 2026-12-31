-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55569674, "Celestial Sword - Eatos", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is always treated as a \"Noble Arms\" card.)\nThe equipped monster gains 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the Graveyard: You can target 1 \"Guardian Eatos\" you control; it gains 500 ATK for each banished monster.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "guardian eatos" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
