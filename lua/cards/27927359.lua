-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27927359, "Harpie Lady 2", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "(This card's name is always treated as \"Harpie Lady\".)\nNegate the effects of Flip monsters this card destroys by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
