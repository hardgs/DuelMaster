-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22200403, "Hypnosister", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains effects based on the total number of cards in both players' Pendulum Zones.\n\u{25cf} 1 or more: This card gains 800 ATK and DEF.\n\u{25cf} 2 or more: At the start of the Damage Step, if this card battles a Pendulum Summoned monster: Destroy that monster.\n\u{25cf} 3 or more: Monsters your opponent controls",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
