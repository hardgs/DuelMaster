-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13386407, "Ravenous Vendread", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Vendread\" monster from your hand, Deck, or GY in face-down Defense Position, except \"Vendread Scavenger\", then apply the following effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "vendread" }, exclude = "vendread scavenger" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
