-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75105429, "Synchro Ejection", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-up Synchro Monster your opponent controls and remove it from play. Then, your opponent draws 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
end)
