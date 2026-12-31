-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57111330, "Therion \"Duke\" Yul", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use the 1st of the following effects of \"Therion \"Duke\" Yul\" once per turn.\n\u{25cf} You can target 1 \"Therion\" monster or 1 Psychic monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n\u{25cf} While you control an Equip Card, \"Therion\" monster",
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
