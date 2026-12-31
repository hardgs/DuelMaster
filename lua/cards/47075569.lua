-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47075569, "Performapal Pendulum Sorcerer", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "If a \"Performapal\" monster(s) is Pendulum Summoned to your field: All \"Performapal\" monsters you currently control gain 1000 ATK until the end of this turn (even if this card leaves the field).",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "performapal" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can target up to 2 cards you control; destroy them, and if you do, add \"Performapal\" monsters with different names from your Deck to your hand, except \"Performapal Pendulum Sorcerer\", equal to the number of cards destroyed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
