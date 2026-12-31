-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54693926, "Dark Ruler No More", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Negate the effects of face-up monsters your opponent currently controls, until the end of this turn, also for the rest of this turn after this card resolves, your opponent takes no damage. Neither player can activate monster effects in response to this card's activation.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
