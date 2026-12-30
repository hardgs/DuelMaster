-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90122655, "Tenmataitei", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in response to the activation of any monster effect activated by a monster that was Normal Summoned/Set." }
end)
