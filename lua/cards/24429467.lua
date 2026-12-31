-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24429467, "Mythical Bestiamorph", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time an opponent's monster effect is activated, place 1 Spell Counter on this card when that effect resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this card with 6 or more Spell Counters to the GY; add 1 Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
