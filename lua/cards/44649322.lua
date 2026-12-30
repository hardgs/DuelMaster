-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44649322, "The Great Mikanko Ceremony", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Mikanko\" monster from your hand, ignoring its Summoning conditions, but return it to the hand during your opponent's End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mikanko" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
