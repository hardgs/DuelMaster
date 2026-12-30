-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19301729, "Digital Bug Registrider", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = 1000, def = 1000 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK/DEF." }
end)
