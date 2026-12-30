-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35050257, "Cyber Larva", function(c)
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no battle damage for the rest of this turn." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Cyber Larva\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "cyber larva" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
