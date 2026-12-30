-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91438674, "Argostars - Glorious Adra", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects in response to the activation of your Continuous Trap Cards or their effects." }
end)
