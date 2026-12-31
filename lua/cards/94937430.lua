-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94937430, "Extra Buck", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a card(s) is added to your Extra Deck, place 1 Spell Counter on this card (max. 3).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can send this card with 3 Spell Counters to the GY; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
