-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51838385, "Theban Nightmare", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 1500 ATK while you have no cards in your hand nor in your Spell & Trap Zones.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
end)
