-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97219708, "Raidraptor - Last Strix", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "heal", n = 100, who = "me" }) end }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent takes no battle damage this turn, also you Special Summon 1 \"Raidraptor\" Xyz Monster from your Extra Deck in Defense Position, but its effects are negated" }
  c:ignition{ range = { "monster" }, description = "also return it to the Extra Deck during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
