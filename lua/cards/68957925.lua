-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68957925, "Link Party", function(c)
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "All Link Monsters you control gain 500 ATK." }
  c:ignition{ range = { "monster" }, description = "Gain 1500 LP.", operation = function(g) kit.op(g, { op = "heal", n = 1500, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Inflict 2000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon 1 monster with 2500 or more ATK from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", atkMin = 2500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy all monsters your opponent controls with 3000 or less ATK.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", atkMax = 3000 }, n = { min = 1, max = 99, all = true } } }) end }
end)
