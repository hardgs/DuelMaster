-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83116692, "Doombearer Psychopompos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: Apply this effect, based on whether your opponent has more monsters in their GY, or more Spells & Traps.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(If they have more monsters, banish this card, and if you do, your opponent banishes 1 monster from their GY.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If they have more Spells & Traps, send this card to the GY, and if you do, your opponent sends 1 monster they control to the GY.) During the End Phase of the next turn after this card was banished: You can Special Summon this banished card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
