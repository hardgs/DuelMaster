-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60145298, "Diabellze the White Witch", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 Spell/Trap from your hand or field to the GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 \"Sinful Spoils\" or \"Diabell\" card from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "sinful spoils", "diabell" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
