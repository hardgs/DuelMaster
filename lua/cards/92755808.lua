-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92755808, "Element Saurus", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains the following effect(s) while there is a monster(s) with the following Attribute(s) on the field.\n\u{25cf} FIRE: This card gains 500 ATK.\n\u{25cf} EARTH: Negate the effects of Effect Monsters destroyed by battle with this card.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
