-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62054060, "Sage of Stillness", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_trap" }, description = "your opponent cannot activate Trap Cards during the next turn." }
end)
