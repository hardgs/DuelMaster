-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90464188, "Obsidian Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate the effects of Spell and Trap Cards that target only 1 face-up DARK monster you control, and destroy them.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "spelltrap", filter = { attribute = "DARK", kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
