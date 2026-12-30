-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93187568, "Spell Striker", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by banishing 1 Spell Card from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack directly." }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no battle damage from attacks involving this card." }
end)
