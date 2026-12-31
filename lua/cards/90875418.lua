-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90875418, "Theorealized Medius", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Power Patron\" card.)\nIf a \"Power Patron\" card is on the field: You can Special Summon this card from your hand, then you can add 1 \"Theorealize\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "theorealize" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster is banished face-up (except during the Damage Step): You can activate 1 of these effects; \u{25cf} Add 1 \"Ars Magna\" card from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish this card, and if you do, Special Summon 1 \"Diactorus\" monster from your " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "diactorus" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
