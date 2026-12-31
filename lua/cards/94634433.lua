-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94634433, "Urgent Tuning", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Battle Phase: Immediately after this effect resolves, Synchro Summon 1 Synchro Monster using monsters you control.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
