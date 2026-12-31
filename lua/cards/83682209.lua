-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83682209, "Piwraithe the Ghost Pirate", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up WATER monster(s) you control, except \"Piwraithe the Ghost Pirate\", is destroyed by battle or card effect, while this card is in your GY: You can Special Summon this card (but banish it when it leaves the field), and if you do, it gains 100 ATK for each WATER monster in your GY, until th",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
