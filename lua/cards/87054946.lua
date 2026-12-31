-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87054946, "Nephthys, the Sacred Flame", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While this card is in the Extra Monster Zone, monsters your opponent controls cannot target \"Nephthys\" monsters in the Main Monster Zones for attacks. This card gains effects based on the number of Ritual Monsters used for its Link Summon.\n\u{25cf} 1+: Cannot be destroyed by battle.\n\u{25cf} 2+: Cannot be destroy",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1200, dur = "end_turn" })
    end,
  }
end)
