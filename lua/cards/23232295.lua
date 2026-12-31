-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23232295, "Battlin' Boxer Lead Yoke", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an Xyz Material(s) is detached from this card: This card gains 800 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
