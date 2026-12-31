-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39956951, "Flash of the Forbidden Spell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only when all of your opponent's Monster Card Zones are occupied by monsters. Destroy all monsters on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
