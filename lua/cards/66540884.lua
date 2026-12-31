-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66540884, "Archfiend Heiress", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY by card effect, or by being destroyed by battle: You can add 1 \"Archfiend\" card from your Deck to your hand, except \"Archfiend Heiress\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "archfiend" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
