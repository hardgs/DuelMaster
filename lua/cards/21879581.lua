-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21879581, "Synchro Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Synchro Monster you control. You do not take any damage until the End Phase of the next turn.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
