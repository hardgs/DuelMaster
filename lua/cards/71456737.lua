-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71456737, "Battlewasp - Sachi the Ceremonial Bow", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can treat it as a Tuner.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only gain this effect once per turn.) If this card is sent to the GY as Synchro Material: You can inflict 100 damage to your opponent for each of your banished \"Battlewasp\" monsters.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
