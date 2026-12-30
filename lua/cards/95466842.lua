-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95466842, "Mermail Abysslung", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, attribute = "WATER", exclude = "this one" } } }) end, description = "Your opponent cannot target face-up WATER monsters for attacks, except this one." }
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", attribute = "WATER" } } }) end, description = "All WATER monsters you control gain 300 ATK." }
end)
