-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36623431, "Iron Core of Koa'ki Meiru", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "During your Draw Phase, if this card is in your Graveyard, you can add this card to your hand instead of drawing, and/or send 1 \"Koa'ki Meiru\" monster from your hand to your Graveyard to add this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
