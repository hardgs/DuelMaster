-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36415522, "Performapal Pinch Helper", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can negate the attack, and if you do, Special Summon 1 \"Performapal\" monster from your Deck, but its effects are negated.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:activate{ description = "You can send this card to the Graveyard;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
