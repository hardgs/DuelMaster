-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10796448, "Ace\u{2605}Spades Speculation", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 Attack Position monster and 1 face-down Defense Position monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", pos = "attack" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects." }
end)
