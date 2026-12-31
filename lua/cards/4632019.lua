-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4632019, "Yamatako Orochi", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card on the field can be treated as a Level 8 monster when used for a Synchro Summon. A Synchro Monster that used this card as material gains this effect based on its original Level.\n\u{25cf} 8 or lower: Gains 800 ATK/DEF.\n\u{25cf} 9 or higher: If this card attacks a Defense Position monster, inflict piercin",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
