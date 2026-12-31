-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33407125, "Labrynth Labyrinth", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If you activate a Set \"Welcome Labrynth\" Normal Trap, you can add this additional effect to that card's effect at resolution.\n\u{25cf} Also after that, destroy 1 card on the field.\nIf you activate a non-\"Labrynth\" Normal Trap Card (except during the Damage Step): You can Special Summon 1 Fiend monster from",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
