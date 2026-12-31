-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95504778, "Triggering Wurm", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Link Material for the Link Summon of a DARK monster: You can Special Summon this card from your GY in Attack Position, to your zone that Link Monster points to, but it cannot be used as Link Material.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed or banished by an effect activated by a Link Monster: Draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
