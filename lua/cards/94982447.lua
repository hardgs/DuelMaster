-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94982447, "Dreiath III, the True Dracocavalry General", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this face-up Tribute Summoned monster leaves the field: You can Special Summon 1 \"True Draco\" or \"True King\" monster from your Deck in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "true draco", "true king" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
