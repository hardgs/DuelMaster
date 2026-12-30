-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16227633, "Mementotlan Bone Back", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Mementoal Tecuhtlica - Combined Creation\" from your hand or Deck, ignoring its Summoning conditions.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mementoal tecuhtlica - combined creation" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
