-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92058902, "Future Fusion Nova", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Fusion Summon 1 LIGHT Machine Fusion Monster from your Extra Deck, using monsters from your Deck, including \"Cyber Dragon\", also for the rest of this turn after this effect resolves, you cannot Special Summon, except Machine monsters, and you cannot declare attacks, exce",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Machine", attribute = "LIGHT", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "deck", filter = { names = { "cyber dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card leaves the field, destroy that monster. When that monster is destroyed, destroy this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
