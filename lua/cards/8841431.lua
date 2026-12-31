-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8841431, "Centur-Ion Primera Primus", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, unless it was Special Summoned from the Extra Deck.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can add 1 \"Emblema\" card from your Deck or GY to your hand, then you can destroy 2 cards (1 on each field).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "emblema" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If a face-up \"Centur-Ion\" card(s) you control leaves the field by an opponent's card effect, while this card is in your GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
