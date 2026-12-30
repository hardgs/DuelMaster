-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25290459, "Level Up!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 monster from your hand or Deck that is listed in the sent monster's text, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
