-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73941492, "Harmonizing Magician", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters you control gain 100 ATK and DEF for each face-up \"Magician\" Pendulum Monster with different names in your Extra Deck.",
    stat = { atk = 100, def = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "magician" }, kind = "monster", faceUp = true }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Pendulum Summoned from the hand: You can Special Summon 1 \"Magician\" Pendulum Monster from your Deck in Defense Position, except \"Harmonizing Magician\", but negate its effects, also banish it when it leaves the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magician" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
