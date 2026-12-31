-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19304410, "Tri-Brigade Springans Kitt", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Tri-Brigade\" or \"Springans\" monster, except \"Tri-Brigade Springans Kitt\": You can Special Summon this card from your hand.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "tri-brigade", "springans" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can Special Summon 1 of the following monsters from your GY in Defense Position, except \"Tri-Brigade Springans Kitt\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
