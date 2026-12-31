-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26523337, "Psiics, Moonlight of the Ghoti", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Fish monster from your Deck to your hand, except \"Psiics, Moonlight of the Ghoti\", then banish 1 Fish monster from your hand or face-up field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fish", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Fish", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "banished", "hand" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can banish 1 Fish monster from your hand, GY, or face-up field, except \"Psiics, Moonlight of the Ghoti\"; Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
