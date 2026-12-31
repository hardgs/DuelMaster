-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57902462, "Divine Knight Ishzark", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "After damage calculation, when this card destroys a monster by battle: Banish that monster.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
