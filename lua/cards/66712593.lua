-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66712593, "Element Soldier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This monster gets the following effect(s) while there is a monster(s) with the following Attribute(s) on the field: \u{25cf} WATER: Control of this card cannot switch. \u{25cf} EARTH: Negate the effect of an Effect Monster that this card destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
