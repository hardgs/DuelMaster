-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6075533, "Terror of Trishula", function(c)
  c:ignition{ range = { "monster" }, description = "Banish 1 card your opponent controls.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Banish 1 card from your opponent's GY.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
