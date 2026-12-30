-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64815084, "Evo-Branch", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it and Special Summon 1 \"Evoltile\" monster in face-down Defense Position from your Deck.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, race = "Reptile" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
