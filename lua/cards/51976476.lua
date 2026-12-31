-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51976476, "Double Trap Hole", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "If your opponent Special Summons a monster(s) in Defense Position: Banish those monster(s) that were Summoned in (and currently in) Defense Position.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
