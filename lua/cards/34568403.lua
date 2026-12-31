-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34568403, "Arcana Force VII - The Chariot", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: If this card destroys an opponent's monster by battle, you can Special Summon that monster to your side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
