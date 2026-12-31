-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95204084, "Koa'ki Meiru Tornado", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can return 1 \"Iron Core of Koa'ki Meiru\" from your hand to the top of the Deck to destroy all Special Summoned monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "iron core of koa'ki meiru" } }, n = { min = 1, max = 1 } }, pos = "top" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
