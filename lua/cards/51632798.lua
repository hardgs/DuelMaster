-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51632798, "Fusilier Dragon, the Dual-Mode Beast", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon/Set this card without Tributing, but its original ATK and DEF become halved.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "permanent" })
    end,
  }
end)
