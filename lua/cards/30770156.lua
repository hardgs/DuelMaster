-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30770156, "Core Transport Unit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can discard 1 card to add 1 \"Iron Core of Koa'ki Meiru\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "iron core of koa'ki meiru" } } })
    end,
  }
end)
