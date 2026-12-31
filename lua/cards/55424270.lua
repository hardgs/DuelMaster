-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55424270, "Mythical Beast Cerberus", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "At the end of the Battle Phase, if this card battled, remove all Spell Counters on it.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
