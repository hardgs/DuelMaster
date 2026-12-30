-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33280639, "Prologue of the Destruction Swordsman", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Buster Dragon\" from your Extra Deck or Graveyard, but destroy it during the End Phase of the next turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "buster dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
