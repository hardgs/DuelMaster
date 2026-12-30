-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93599951, "Dark Spirit of the Silent", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate that attack, and select another face-up monster your opponent controls.", operation = function(g) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "attack" }) end }
end)
