-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22134079, "Gravekeeper's Ambusher", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is flipped face-up: You can target 1 card in your opponent's GY; place that target on the bottom of their Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY after being flipped face-up: You can target 1 \"Necrovalley\" card in your GY; add that target to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "necrovalley" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "These effects are unaffected by \"Necrovalley\".",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
