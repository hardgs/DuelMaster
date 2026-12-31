-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59951714, "Majiosheldon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is Tributed for a Tribute Summon, during your next Standby Phase: You can Special Summon this card from your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
