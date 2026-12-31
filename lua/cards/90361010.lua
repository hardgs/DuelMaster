-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90361010, "Superheavy Samurai Soulpiercer", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the Graveyard: You can add 1 \"Superheavy Samurai\" monster from your Deck to your hand, except \"Superheavy Samurai Soulpiercer\".",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "superheavy samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
