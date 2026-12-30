-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9275482, "UFOLight", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card on the field with card effects, except during the Battle Phase." }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, then you must banish any number of cards from your hand (min. 1), and if you do, this card gains 500 ATK for each.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
