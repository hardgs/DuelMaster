-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88975532, "Pitch-Black Warwolf", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_trap" }, description = "Your opponent cannot activate Trap Cards during the Battle Phase." }
end)
