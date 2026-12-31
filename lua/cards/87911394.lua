-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87911394, "Number C39: Utopia Ray Victory", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. If this card has a \"Utopia\" monster as an Xyz Material, it gains this effect.\n\u{25cf} When this card declares an attack on a face-up monster your opponent controls: You can detach 1 Xyz Material from",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
