-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79747096, "Number C1: Numeron Chaos Gate Sunya", function(c)
  c:ignition{
    range = { "monster" },
    description = "(Transfer its materials to this card.) If this card is Xyz Summoned: Banish all monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your next Standby Phase after this card was banished: You can Special Summon this banished card, then if \"Numeron Network\" is in your Field Zone, inflict damage to your opponent equal to the combined ATK of all banished Xyz Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
