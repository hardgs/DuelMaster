-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67511500, "Lady of D.", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", faceUp = true, race = "Dragon" } } }) end, description = "Your opponent cannot target face-up Dragon-Type monsters you control for attacks." }
end)
