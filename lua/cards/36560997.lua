-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36560997, "Core Overclock", function(c)
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", faceUp = true, names = { "koa'ki meiru" } } } }) end, description = "All face-up \"Koa'ki Meiru\" monsters you control gain 500 ATK." }
end)
