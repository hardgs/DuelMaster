-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69599136, "Floodgate Trap Hole", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When your opponent Summons a monster(s): Change that monster(s) to face-down Defense Position. Monsters changed to face-down Defense Position by this effect cannot change their battle positions.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
