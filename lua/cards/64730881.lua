-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64730881, "Time Thief Adjuster", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you Normal or Special Summon a \"Time Thief\" monster(s), except \"Time Thief Adjuster\" (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Normal or Special Summoned: You can send 1 \"Time Thief\" card from your Deck to the GY, except \"Time Thief Adjuster\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "time thief" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
