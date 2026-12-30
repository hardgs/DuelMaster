-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89086647, "Okiku's Dish Count", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects." }
  c:ignition{ range = { "monster" }, description = "Send this card to the GY.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:activate{ description = "You can send the top 10 cards of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 10, who = "me" }) end }
end)
