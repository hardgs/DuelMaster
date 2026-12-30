-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88305705, "Brave-Eyes Pendulum Dragon", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", faceUp = true } } }) end, description = "You can change the ATK of all face-up monsters your opponent currently controls to 0, also, for the rest of this turn, other monsters you control cannot attack." }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
