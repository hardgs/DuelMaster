-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36029076, "Hundred-Footed Horror", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If your opponent controls a monster and you control no monsters, you can Normal Summon this card without Tributing, but its original ATK becomes 1300.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1300 })
    end,
  }
end)
