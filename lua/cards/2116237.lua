-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2116237, "Loka Samsara", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Heart\" monster with 3000 ATK from your Extra Deck, ignoring its Summoning conditions, but it can only activate its effects once while face-up on the field", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "heart" }, atk = 3000 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = true }) end }
  c:activate{ description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
