-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26669055, "Sage of Silence", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_spell" }, description = "your opponent cannot activate Spell Cards during the next turn." }
end)
