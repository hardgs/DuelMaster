-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87319876, "Trust Guardian", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, that Synchro Monster cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isSynchro = true }, t, g) end,
  }
end)
