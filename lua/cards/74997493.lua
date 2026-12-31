-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74997493, "Saryuja Skull Dread", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains effects based on the number of materials used for its Link Summon.\n\u{25cf} 2+: If a monster(s) is Normal or Special Summoned to a zone this card points to: That monster(s) gains 300 ATK/DEF.\n\u{25cf} 3+: Once per turn, during your Main Phase: You can Special Summon 1 monster from your hand.\n\u{25cf} 4: ",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 4, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 3, max = 3 } }, pos = "bottom" })
    end,
  }
end)
