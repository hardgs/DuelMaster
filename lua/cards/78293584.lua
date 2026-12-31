-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78293584, "Filia Diabell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Level 8 or higher \"Diabell\" monster from your Deck to your hand, or if only your opponent controls a monster, you can Special Summon it instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "diabell" }, kind = "monster", levelMin = 8 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can make all \"Diabell\" monsters you currently control gain 500 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "diabell" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
