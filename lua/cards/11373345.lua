-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11373345, "Proof of Powerlessness", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Monsters you control cannot attack this turn.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
