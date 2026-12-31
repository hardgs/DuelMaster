-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89222931, "Machine King Prototype", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 100 ATK and DEF for each Machine-Type monster on the field, except this card.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
