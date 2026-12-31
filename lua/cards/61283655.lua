-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61283655, "Trickstar Candina", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can add 1 \"Trickstar\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "trickstar" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
