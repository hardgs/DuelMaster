-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14463695, "Predapruning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by targeting 1 \"Predaplant\" monster in your Graveyard; Special Summon it and equip it with this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field, destroy that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
