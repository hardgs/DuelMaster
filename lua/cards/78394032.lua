-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78394032, "Motor Shell", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the GY: You can Special Summon 1 \"Engine Token\" (Machine/EARTH/Level 1/ATK 200/DEF 200) in Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Engine", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
