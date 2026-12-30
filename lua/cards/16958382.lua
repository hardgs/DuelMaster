-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16958382, "Malefic Paradigm Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon that monster from the Extra Deck, also you can only attack with \"Malefic\" monsters for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
