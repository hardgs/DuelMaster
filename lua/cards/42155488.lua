-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42155488, "Genomix Fighter", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon this card without Tributing, but its original ATK is halved and its Level becomes 3.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, value = 3, dur = "permanent" })
    end,
  }
end)
