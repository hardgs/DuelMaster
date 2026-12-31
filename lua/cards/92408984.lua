-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92408984, "The Dragon's Bead", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card from your hand. Negate the effect of a Trap Card that targets 1 face-up Dragon-Type monster and destroy the Trap Card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { race = "Dragon", kind = "trap", faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
