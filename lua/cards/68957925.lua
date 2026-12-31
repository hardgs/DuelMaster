-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68957925, "Link Party", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Apply this effect depending on the number of different original Attributes of the Link Monsters on the field.\n\u{25cf} 1: All Link Monsters you control gain 500 ATK.\n\u{25cf} 2: All Link Monsters your opponent controls lose 1000 ATK.\n\u{25cf} 3: Gain 1500 LP.\n\u{25cf} 4: Inflict 2000 damage to your opponent.\n\u{25cf} 5: Special Summo",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMin = 2500 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", atkMax = 3000 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
