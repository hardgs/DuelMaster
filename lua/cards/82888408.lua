-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82888408, "The Fabled Cerburrel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is discarded to the GY: Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
