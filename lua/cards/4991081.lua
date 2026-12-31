-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4991081, "Harpie's Pet Dragon - Fearsome Fire Blast", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a Level 6 or lower WIND monster: You can Special Summon this card from your hand in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can send 1 WIND Winged Beast monster from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Winged Beast", attribute = "WIND", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
