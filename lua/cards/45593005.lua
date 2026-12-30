-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45593005, "Morphtronic Magnen Bar", function(c)
  c:ignition{ range = { "monster" }, description = "Monsters you control cannot attack.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
