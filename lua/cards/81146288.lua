-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81146288, "Rosaria, the Stately Fallen Angel", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can negate the effects of all other face-up cards currently on the field, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
