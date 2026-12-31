-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52854600, "Tenyi Spirit - Suruya", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Wyrm monster, or a face-up non-Effect Monster: You can Special Summon this card from your hand.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Wyrm", kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as material for a Wyrm Synchro Monster: You can Special Summon 1 \"Tenyi\" Link Monster from your Extra Deck (but it cannot be used as Link Material), then you lose LP equal to its Link Rating x 1000.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "tenyi" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
