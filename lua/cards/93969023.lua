-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93969023, "Black Metal Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Red-Eyes\" monster you control; equip this monster from your hand or field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "red-eyes" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 600 ATK.",
    stat = { atk = 600 },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can add 1 \"Red-Eyes\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "red-eyes" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
