-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98867329, "Cursed Armaments", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster loses 600 ATK for each monster you control.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the Graveyard: You can target 1 face-up monster your opponent controls; equip it with this card.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
