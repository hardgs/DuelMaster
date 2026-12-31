-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9373534, "Fuhma Shuriken", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Ninja\" monster. It gains 700 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent from the field to the Graveyard: Inflict 700 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
end)
