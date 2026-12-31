-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62271284, "Justi-Break", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent declares an attack against a face-up Normal Monster you control. Destroy all monsters on the field, except face-up Attack Position Normal Monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
