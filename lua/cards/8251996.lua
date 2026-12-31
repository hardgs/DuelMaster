-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8251996, "Ojama Delta Hurricane!!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all cards on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
