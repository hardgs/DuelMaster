-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46502744, "Retaliating \"C\"", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when your opponent activates a Spell Card that includes an effect that Special Summons a monster(s): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the Graveyard: You can add 1 EARTH Insect-Type monster with 1500 or less ATK from your Deck to your hand, except \"Retaliating \"C\"\".",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Insect", attribute = "EARTH", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
