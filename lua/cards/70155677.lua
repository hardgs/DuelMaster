-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70155677, "Dreaming Nemleria", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can place 1 \"Nemleria\" Continuous Spell from your Deck or GY face-up on your field, and if you do, add this card to your Extra Deck face-up.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: For every 3 of your face-down banished cards, you can banish up to 1 card from your opponent's field and/or GY, face-down, then shuffle 1 of your face-down banished cards into your Deck for each card you banished by this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
