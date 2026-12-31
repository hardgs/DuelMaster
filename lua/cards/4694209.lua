-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4694209, "Card Guard", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: Place 1 Guard Counter on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Guard", n = 1, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Guard Counter on it.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 other face-up card you control; remove 1 Guard Counter from this card, and if you do, place 1 Guard Counter on that target (if that card would ever be destroyed, remove 1 Guard Counter from it instead).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Guard", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "Guard", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
