-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4022819, "Hieratic Dragon of Eset", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon this card without Tributing, but its original ATK becomes 1000.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1000 })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up Dragon-Type Normal Monster on the field; the Levels of all face-up \"Hieratic\" monsters currently on the field become the Level of that monster, until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Dragon", kind = "monster", isNormal = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is Tributed: Special Summon 1 Dragon-Type Normal Monster from your hand, Deck, or Graveyard, and make its ATK and DEF 0.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
