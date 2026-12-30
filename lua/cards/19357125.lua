-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19357125, "Dark Hunter", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 400 ATK." }
  c:ignition{ range = { "monster" }, description = "You can send this card to the Graveyard to destroy all face-down monsters your opponent controls.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
