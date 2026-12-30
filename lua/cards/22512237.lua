-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22512237, "Mechanical Hound", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_spell" }, description = "your opponent cannot activate Spell Cards." }
end)
