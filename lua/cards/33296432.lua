-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33296432, "Dogmatika Adin, the Enlightened", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster Special Summoned from the Extra Deck.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "If a monster Special Summoned from the Extra Deck is on the field: You can Special Summon this card from your hand.",
    condition = function(g) return true and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is destroyed by battle or card effect: You can Special Summon 1 \"Dogmatika\" monster from your Deck, except \"Dogmatika Adin, the Enlightened\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dogmatika" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
