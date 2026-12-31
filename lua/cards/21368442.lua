-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21368442, "S-Force Gravitino", function(c)
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each of your opponent's monsters in the same column as one of your \"S-Force\" monsters is banished when it leaves the field.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"S-Force\" card from your Deck to your hand, except \"S-Force Gravitino\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "s-force" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
