-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18158397, "Natural Disaster", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 500 damage to your opponent each time a card(s) they control is destroyed and sent to the Graveyard by the effect of a \"Cloudian\" monster.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
