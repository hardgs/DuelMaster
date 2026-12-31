-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30123142, "Synchro Strike", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target Synchro Summoned monster gains 500 ATK for each Synchro Material Monster used to Summon it, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
