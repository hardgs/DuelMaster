-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85446833, "Zerozerock", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, pos = "attack", atk = 0 } } }) end, description = "Your opponent cannot target face-up Attack Position monsters with 0 ATK for attacks." }
end)
