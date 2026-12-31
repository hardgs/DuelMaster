-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66069967, "Prediction Princess Bibliomuse", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can add 1 \"Prediction Princess\" monster, except \"Prediction Princess Bibliomuse\", and 1 Ritual Spell from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "prediction princess", "prediction princess bibliomuse" }, kind = "spell", isRitual = true, exclude = "prediction princess bibliomuse" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is Tributed and sent to the GY: You can Special Summon this card in face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
