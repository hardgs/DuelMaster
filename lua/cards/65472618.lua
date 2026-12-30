-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65472618, "Dragodies, the Empowered Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Warrior or Spellcaster-Type monster with 2000 or less ATK from your Deck to your hand, except \"Dragodies, the Empowered Warrior\", during the End Phase of this turn.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", names = { "dragodies, the empowered warrior" }, exclude = "deck", atkMax = 2000 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
