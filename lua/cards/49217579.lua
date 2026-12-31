-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49217579, "Mirage Knight", function(c)
  c:ignition{
    range = { "grave" },
    description = "During the End Phase of a turn this card attacked or was attacked: Banish this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
