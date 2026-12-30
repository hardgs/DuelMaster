-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95561146, "Apophis the Serpent", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as a Normal Monster (Reptile/EARTH/Level 4/ATK 1600/DEF 1800) (this card is also still a Trap)", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:activate{ description = "You can add 1 \"Embodiment of Apophis\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "embodiment of apophis" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
