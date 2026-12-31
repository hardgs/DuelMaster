-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66870733, "Yuki-Onna, the Ice Mayakashi", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Synchro Monster(s) in your possession is destroyed by battle or an opponent's card effect while this card is on the field: You can target 1 face-up monster on the field; its ATK/DEF become half its current ATK/DEF until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "end_turn" })
    end,
  }
end)
