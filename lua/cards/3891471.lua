-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3891471, "Psychic Tuning", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Psychic-Type monster in your Graveyard and Special Summon it in Attack Position. It is treated as a Tuner monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is removed from the field, destroy that monster. When that monster is removed from the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard, take damage equal to that monster's Level x 400.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
