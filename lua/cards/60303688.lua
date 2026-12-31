-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60303688, "Dogmatika Ecclesia, the Virtuous", function(c)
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
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can activate this effect; add 1 \"Dogmatika\" card from your Deck to your hand, except \"Dogmatika Ecclesia, the Virtuous\", also you cannot Special Summon monsters from the Extra Deck for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dogmatika" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
