-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49820233, "Performapal Gatlinghoul", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent for each card on the field, then, if this card was Fusion Summoned using a Pendulum Monster as Material", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
