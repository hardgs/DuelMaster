-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7672244, "Shien's Spy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up monster you control to activate this card. Give control of the selected monster to your opponent until the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "opponent" })
    end,
  }
end)
