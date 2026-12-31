-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7617062, "Ghostrick Museum", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters you control, except \"Ghostrick\" monsters, cannot attack. Monsters cannot attack face-down Defense Position monsters, but can attack directly if all monsters their opponent controls are face-down Defense Position. At the end of the Damage Step, change any monster that inflicted battle damage",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
