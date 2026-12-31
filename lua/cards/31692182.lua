-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31692182, "Koa'ki Meiru Hydro Barrier", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can return 1 \"Iron Core of Koa'ki Meiru\" from your hand to the top of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "iron core of koa'ki meiru" } }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
