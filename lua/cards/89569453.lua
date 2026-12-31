-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89569453, "Banishing Trap Hole", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When your opponent Summons a monster(s) with 1500 or less ATK: Banish that monster(s) with 1500 or less ATK, face-down.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
