-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11475049, "Artifact Achilleshield", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", names = { "artifact" } } } }) end, description = "Your opponent cannot target \"Artifact\" monsters you control for attacks for the rest of this turn." }
end)
