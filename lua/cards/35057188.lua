-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35057188, "Battlewasp - Grand Partisan the Revolution", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "Insect Synchro Monsters you control gain 200 ATK for each of your banished Insect monsters.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Insect", kind = "monster", isSynchro = true }, t, g) end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can Special Summon it, then you can destroy cards your opponent controls up to the number of your banished Insect monsters, then inflict 500 damage to your opponent for each card destroyed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
