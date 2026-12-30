-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8062132, "Vennominaga the Deity of Poisonous Snakes", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "reptile-type monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "reptile-type monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each Reptile-Type monster in your Graveyard." }
  c:trigger{ range = { "grave" }, description = "Special Summon this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
