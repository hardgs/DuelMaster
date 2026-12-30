-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45298492, "Scarred Warrior", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, race = "Warrior", exclude = "this one" } } }) end, description = "Your opponent cannot target face-up Warrior-Type monsters for attacks, except this one." }
end)
