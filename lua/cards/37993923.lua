-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37993923, "Junk Gardna", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the Graveyard, you can select 1 monster on the field and change its battle position.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
