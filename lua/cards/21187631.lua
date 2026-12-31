-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21187631, "Altergeist Dragvirion", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed and sent to the GY: You can Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
