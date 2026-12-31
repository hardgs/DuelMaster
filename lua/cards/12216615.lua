-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12216615, "Koa'ki Meiru Shield", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent's monster declares an attack if you have 2 or more \"Iron Core of Koa'ki Meiru\" in your Graveyard. Destroy all face-up Attack Position monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
