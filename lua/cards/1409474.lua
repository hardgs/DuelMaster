-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1409474, "Hazy Flame Sphynx", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
  c:ignition{ range = { "monster" }, description = "send the top card of your Deck to the Graveyard, then if it was the declared card type", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 FIRE monster from your hand or Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "FIRE" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
