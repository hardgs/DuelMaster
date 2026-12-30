-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8078366, "Atlantean Attack Squad", function(c)
  c:continuous{ stat = { atk = 800, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 800 ATK while you control a face-up Fish, Sea Serpent, or Aqua-Type monster other than this card." }
end)
