-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83289866, "Witchcrafter Bystreet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The first time each \"Witchcrafter\" monster you control would be destroyed each turn, by battle or card effect, it is not destroyed. You can only use 1 of the following effects of \"Witchcrafter Bystreet\" per turn, and only once that turn.\n\u{25cf} If a \"Witchcrafter\" monster you control would discard to act",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
