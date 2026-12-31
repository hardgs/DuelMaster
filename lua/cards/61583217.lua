-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61583217, "Cynet Universe", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Link Monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isLink = true }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 monster in the GY; shuffle it into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card on the field is destroyed by a card effect: Send all monsters in the Extra Monster Zones to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
