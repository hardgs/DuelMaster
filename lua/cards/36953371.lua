-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36953371, "Superheavy Samurai Ogre Shutendoji", function(c)
  c:continuous{ props = { "attack_in_defense" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack while in face-up Defense Position." }
  c:ignition{ range = { "monster" }, description = "You can destroy all Spell and Trap Cards your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
