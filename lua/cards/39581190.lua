-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39581190, "Subterror Nemesis Archer", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Subterror\" monster from your Deck in face-up or face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "subterror" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
