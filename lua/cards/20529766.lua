-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20529766, "Super-Electromagnetic Voltech Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effect of a Spell or Trap Card that targets this 1 card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:continuous{ stat = { atk = 1000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK." }
end)
