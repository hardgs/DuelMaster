-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88132637, "Twin-Headed Wolf", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you control another Fiend monster, negate the effects of Flip monsters destroyed by battle with this card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
