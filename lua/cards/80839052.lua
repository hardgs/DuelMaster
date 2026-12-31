-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80839052, "Koa'ki Meiru Supplier", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Rock monster you control is sent to the GY (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add from your Deck to your hand, 1 \"Iron Core of Koa'ki Meiru\" or 1 card that specifically lists \"Iron Core of Koa'ki Meiru\" in its text, except \"Koa'ki Meiru Supplier\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
