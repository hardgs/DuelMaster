-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64373401, "Superheavy Samurai Trumpeter", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have no Spell/Trap Cards in your Graveyard, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is Tributed for the Tribute Summon of a \"Superheavy Samurai\" monster and sent to the Graveyard, and you have no Spell/Trap Cards in your Graveyard: You can Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "superheavy samurai" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
