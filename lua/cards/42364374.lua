-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42364374, "Arsenal Bug", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you control no other Insect-Type monsters, this card's ATK and DEF become 1000.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "def", value = 1000 })
    end,
  }
end)
