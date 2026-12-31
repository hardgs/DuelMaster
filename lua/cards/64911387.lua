-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64911387, "Materiactor Zeptwing", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Materiactor\" card: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned, or flipped face-up: You can add 1 \"Materiactor\" card from your Deck to your hand, except \"Materiactor Zeptwing\", then you can either add to your hand or Special Summon, 1 Level 3 Normal Monster from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "materiactor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
