-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88033975, "Armades, Keeper of Boundaries", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects until the end of the Damage Step." }
end)
