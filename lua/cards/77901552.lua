-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77901552, "Hieratic Dragon of Tefnuit", function(c)
  c:ignition{
    range = { "hand" },
    description = "If only your opponent controls a monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is Tributed: Special Summon 1 Dragon Normal Monster from your hand, Deck, or GY, but make its ATK/DEF 0.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
