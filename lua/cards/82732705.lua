-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82732705, "Skill Drain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by paying 1000 LP. Negate the effects of all face-up monsters while they are face-up on the field (but their effects can still be activated).",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
