-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13997673, "Core Compression", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand and discard 1 \"Koa'ki Meiru\" monster to activate this card. Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "koa'ki meiru" }, kind = "monster" } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
