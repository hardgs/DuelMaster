-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42868711, "Gora Turtle of Illusion", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate the effect of Spell and Trap Cards controlled by your opponent that target this face-up card on the field.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
