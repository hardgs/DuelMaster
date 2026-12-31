-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75878039, "Satellarknight Deneb", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can add 1 \"tellarknight\" monster from your Deck to your hand, except \"Satellarknight Deneb\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tellarknight" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
