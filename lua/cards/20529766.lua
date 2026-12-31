-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20529766, "Super-Electromagnetic Voltech Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you Tribute Summon this card by Tributing 1 of the following monsters, it gains the appropriate effect:\n\u{25cf} Batteryman D: Negate the effect of a Spell or Trap Card that targets this 1 card.\n\u{25cf} Batteryman C: During battle between this attacking card and a Defense Position monster whose DEF is lower t",
    operation = function(g)
      kit.op(g, { op = "tributeSummon", sel = { t = "self" }, tributes = { t = "cards", who = "me", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
