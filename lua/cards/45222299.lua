-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45222299, "Evigishki Gustkraken", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "When this card is Ritual Summoned: Look at up to 2 random cards in your opponent's hand, then shuffle 1 of them into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
