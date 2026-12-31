-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11224934, "Reinforced Space", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each face-up Xyz Monster you control gains 300 ATK for each Xyz Material attached to it, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isXyz = true, faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
