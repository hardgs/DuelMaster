-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76543119, "Gimmick Puppet Des Troy", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once while face-up on the field: You can target 1 \"Gimmick Puppet\" monster on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "gimmick puppet" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the GY: You can Special Summon 1 or 2 \"Gimmick Puppet\" monsters from your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gimmick puppet" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
