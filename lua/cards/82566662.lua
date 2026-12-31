-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82566662, "Taotie Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains effects based on the card types (Fusion/Synchro/Xyz) of materials used for its Link Summon.\n\u{25cf} Fusion: Your opponent cannot activate monster effects during the Battle Phase.\n\u{25cf} Synchro: Your opponent cannot activate Spell/Trap Cards and effects during your Main Phase.\n\u{25cf} Xyz: Your oppon",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" })
    end,
  }
end)
