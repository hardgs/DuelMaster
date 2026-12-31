-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73578229, "Pole Position", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "The face-up monster(s) with the highest ATK on the field is unaffected by the effects of Spell Cards. When \"Pole Position\" is removed from the field, destroy the face-up monster(s) with the highest ATK on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
