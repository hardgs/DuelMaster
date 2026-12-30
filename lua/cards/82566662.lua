-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82566662, "Taotie Dragon", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_monster" }, description = "Your opponent cannot activate monster effects during the Battle Phase." }
end)
