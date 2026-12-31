-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30194529, "Ningirsu the World Chalice Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: Draw cards equal to the number of \"World Chalice\" monsters this card points to.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the GY: You can Special Summon 1 \"World Chalice\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "world chalice" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
