-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75417459, "Release Restraint", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Gearfried the Swordmaster\" from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gearfried the swordmaster" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
