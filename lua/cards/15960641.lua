-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15960641, "Mirage Dragon", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_trap" }, description = "Your opponent cannot activate Trap Cards during the Battle Phase." }
end)
