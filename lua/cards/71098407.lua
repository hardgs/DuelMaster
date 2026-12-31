-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71098407, "Memory Loss", function(c)
  c:quick{
    range = { "set" },
    speed = 3,
    description = "When a face-up Attack Position monster your opponent controls just activated an effect (except during the Damage Step): Negate that effect, and if you do, change that monster to face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
