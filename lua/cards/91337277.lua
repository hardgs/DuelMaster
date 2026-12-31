-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91337277, "Big Inflate Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned: You can banish the top 50 cards of your Deck, face-down; this card's ATK becomes 10,000 until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 10 })
    end,
  }
end)
