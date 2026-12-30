-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76384284, "Trojan Gladiator Beast", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Gladiator Beast\" monster from your hand to your opponent's side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gladiator beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
