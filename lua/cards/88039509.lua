-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88039509, "Einroid", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can send 2 Level 4 or lower Machine monsters from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Machine", kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } } })
    end,
  }
end)
