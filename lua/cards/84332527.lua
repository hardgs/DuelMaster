-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84332527, "Therion \"Bull\" Ain", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each of the following effects of \"Therion \"Bull\" Ain\" once per turn.\n\u{25cf} You can target 1 \"Therion\" monster or 1 Warrior monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n\u{25cf} You can target 1 \"Therion\" card you control and 1 car",
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
