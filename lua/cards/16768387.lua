-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16768387, "Big Eye", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Look at up to 5 cards from the top of your Deck, then place them on the top of the Deck in any order.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
