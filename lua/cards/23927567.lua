-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23927567, "An Owl of Luck", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Select 1 Field Spell Card from your Deck and place it on top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
