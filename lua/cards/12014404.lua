-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12014404, "Gagaga Cowboy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can detach 1 Xyz Material from this card; apply this effect, depending on this card's current battle position.\n\u{25cf} Attack Position: If this card attacks an opponent's monster this turn, it gains 1000 ATK, also the opponent's monster loses 500 ATK, during the Damage Step only.\n\u{25cf} Defe",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
