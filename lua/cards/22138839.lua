-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22138839, "Predaplant Banksiogre", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by Tributing 1 opponent's monster with a Predator Counter.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent from the field to the GY: Place 1 Predator Counter on each face-up monster your opponent controls, and if you do, any of those monsters that are Level 2 or higher become Level 1 as long as they have a Predator Counter.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Predator", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
