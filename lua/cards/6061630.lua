-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6061630, "Magical Exemplar", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Spell Card is activated, place 2 Spell Counters on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can remove any number of Spell Counters from this card; Special Summon 1 Spellcaster monster from your hand or GY whose Level is equal to the number of Spell Counters you removed.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
