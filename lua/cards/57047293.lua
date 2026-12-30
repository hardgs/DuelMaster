-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57047293, "Eye of the Void", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Infernoid\" monster from your hand, ignoring its Summoning conditions, but its effects are negated until the end of this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "infernoid" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
