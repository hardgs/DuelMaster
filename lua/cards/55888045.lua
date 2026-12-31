-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55888045, "Number C106: Giant Red Hand", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card has a \"Number\" monster as an Xyz Material, it gains this effect.\n\u{25cf} Once per turn, during either player's turn, when a card or effect is activated on the field: Detach 1 Xyz Material from this card, and if you do, negate the effects of all other face-up cards currently on the field until",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
