-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73778008, "Rage of the Deep Sea", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 500 ATK and DEF for each Fish, Sea Serpent, or Aqua-Type monster in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
