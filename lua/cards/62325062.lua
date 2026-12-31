-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62325062, "Adhesion Trap Hole", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When your opponent Summons a monster(s): Halve that monster(s)'s original ATK.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
