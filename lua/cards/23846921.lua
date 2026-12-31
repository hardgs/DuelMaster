-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23846921, "Arcana Force XXI - The World", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: During your End Phase, you can send 2 monsters you control to the Graveyard to skip your opponent's next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
