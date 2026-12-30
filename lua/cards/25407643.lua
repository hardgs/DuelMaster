-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25407643, "Secret Sanctuary of the Spellcasters", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "That monster cannot attack or activate its effects this turn.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
