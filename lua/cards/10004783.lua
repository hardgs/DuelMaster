-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10004783, "Crystal Release", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Crystal Beast\" monster. It gains 800 ATK.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the GY: You can place 1 \"Crystal Beast\" monster from your Deck face-up in your Spell & Trap Zone as a Continuous Spell.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "placeSpell", sel = { t = "search", who = "me", where = "deck", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
