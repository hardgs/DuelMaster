-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91985515, "Koa'ki Meiru Initialize!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 \"Koa'ki Meiru\" monster to add 1 \"Iron Core of Koa'ki Meiru\" from your Deck or Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = { "deck", "grave", "hand" }, filter = { names = { "koa'ki meiru", "iron core of koa'ki meiru" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
