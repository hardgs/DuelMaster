-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18046862, "Grief Tablet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control the equipped monster: You can add 1 \"Wedju\" card from your Deck to your hand, except \"Grief Tablet\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "wedju" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY because the equipped monster is destroyed: You can inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
