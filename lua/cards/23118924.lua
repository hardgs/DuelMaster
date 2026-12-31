-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23118924, "Element Doom", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This monster gets the following effect(s) while there is a monster(s) with the following Attribute(s) on the field: \u{25cf} EARTH: Negate the effect of an Effect Monster that this card destroyed by battle. \u{25cf} WIND: If this card destroyed your opponent's monster by battle, it can attack once again in a row.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
