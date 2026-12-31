-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43543777, "Izanami", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned or flipped face-up, you can discard 1 card to add 1 Spirit monster from your Graveyard to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "monster" } })
    end,
  }
end)
