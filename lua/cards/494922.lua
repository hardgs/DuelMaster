-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(494922, "Superheavy Samurai Warlord Susanowo", function(c)
  c:continuous{ props = { "attack_in_defense" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack while in face-up Defense Position." }
end)
