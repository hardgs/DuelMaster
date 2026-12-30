-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65612454, "Wattcube", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 100 ATK for each Thunder-Type monster in your Graveyard.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 100, def = 0, dur = "permanent" }) end }
  c:continuous{ stat = { atk = 1000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "grave", kind = "monster", faceUp = true, race = "Thunder" } } }) end, description = "You can send this face-up card from the field to the Graveyard to have 1 face-up Thunder-Type monster you control gain 1000 ATK." }
end)
