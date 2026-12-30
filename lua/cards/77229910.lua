-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77229910, "Morphtronic Forcefield", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of a Spell or Trap Card that would destroy a face-up \"Morphtronic\" monster you control and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "morphtronic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
