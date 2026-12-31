-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90330453, "Last Day of Witch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all face-up Spellcaster-Type monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Spellcaster", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
