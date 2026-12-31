-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40867519, "Silent Insect", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is changed to Defense Position when it is Normal Summoned or Flip Summoned. Negate the effects of all Continuous Spell Cards and Continuous Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell", isContinuous = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
