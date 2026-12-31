-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2801664, "Ancient Warriors - Valiant Zhang De", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 300 ATK for each monster your opponent controls, during your turn only. You can only use each of the following effects of \"Ancient Warriors - Valiant Zhang De\" once per turn.\n\u{25cf} If you control 2 or more \"Ancient Warriors\" monsters: You can Special Summon this card from your hand.\n\u{25cf} If your oppo",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
