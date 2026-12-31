-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6128460, "Wightbaking", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can add 2 monsters with different names from your Deck to your hand, except \"Wightbaking\", that are either \"Skull Servant\" or mention it, then discard 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
