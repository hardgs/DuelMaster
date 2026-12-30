-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9560338, "Reaper of Prophecy", function(c)
  c:continuous{ stat = { atk = 600, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 600 ATK." }
  c:ignition{ range = { "monster" }, description = "Add 1 \"Spellbook\" Spell Card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spellbook" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
