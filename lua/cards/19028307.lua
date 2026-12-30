-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19028307, "Beast Machine King Barbaros \u{dc}r", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by banishing 1 Machine-Type monster and 1 Beast-Warrior-Type monster from your hand, field, and/or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent takes no battle damage." }
end)
