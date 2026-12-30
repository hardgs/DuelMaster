-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13758665, "Magician's Left Hand", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effect of your opponent's first Trap Card or effect that resolves each turn while you control a Spellcaster monster", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
