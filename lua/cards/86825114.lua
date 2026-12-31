-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86825114, "Trickstar Nightshade", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Link Material for the Link Summon of a \"Trickstar\" monster: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
