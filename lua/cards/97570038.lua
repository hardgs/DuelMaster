-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97570038, "Kaminote Blow", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy the monster(s) that battle with these monsters on your side of the field this turn, at the end of each Damage Step.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
