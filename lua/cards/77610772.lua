-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77610772, "Ib the World Chalice Priestess", function(c)
  c:continuous{
    range = { "monster" },
    description = "2 monsters with different Types and Attributes\nThis linked card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can Special Summon 1 \"World Chalice\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "world chalice" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
