-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96561011, "Red-Eyes Darkness Dragon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "dragon-type monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "dragon-type monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each Dragon-Type monster in your Graveyard." }
end)
