-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60258960, "Legendary Flame Lord", function(c)
  c:ignition{
    range = { "monster" },
    description = "Remove 3 Spell Counters from this card to destroy all monsters on the field except this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Spell", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
