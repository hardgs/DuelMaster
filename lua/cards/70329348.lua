-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70329348, "Fire Formation - Tenken", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast-Warrior" } } }) end, description = "(This applies even if this card leaves the field.) All Beast-Warrior-Type monsters you control gain 300 ATK." }
end)
