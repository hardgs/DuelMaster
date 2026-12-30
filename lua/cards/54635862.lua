-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54635862, "Gentlemander", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", exclude = "this one" } } }) end, description = "Your opponent's monsters cannot attack any monsters, except this one." }
end)
