-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8102334, "Gate Blocker", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Negate the effects of your opponent's Field Spells. Your opponent cannot place counters on cards on the field. Your opponent cannot target other monsters you control with card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { isFieldSpell = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
