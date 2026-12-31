-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25132288, "Light End Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "At attack declaration, if this card battles another monster: You can have this card lose 500 ATK and DEF (permanently), and the monster this card is battling loses 1500 ATK and DEF until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "permanent" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -1500, dur = "permanent" })
    end,
  }
end)
