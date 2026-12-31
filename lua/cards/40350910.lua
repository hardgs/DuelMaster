-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40350910, "Timidity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can destroy Set Spell and Trap Cards on the field until your opponent's next End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
