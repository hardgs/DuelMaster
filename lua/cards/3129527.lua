-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3129527, "Sleepy Scapegoats", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 \"Swiftwind Panther Warrior\" from your Deck, also for the rest of this turn, you cannot Special Summon from the Extra Deck, except Fusion Monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "swiftwind panther warrior" }, exclude = "fusion monsters", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
