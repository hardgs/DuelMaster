-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8025950, "Gadget Box", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Morphtronic\" card.)\nWhen this card is activated: Place 3 Morph Counters on it.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Morph", n = 3, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can remove 1 Morph Counter from your field, and if you do, Special Summon 1 \"Gadget Box Token\" (Machine/EARTH/Level 1/ATK 0/DEF 0). While that Token is in the Monster Zone, the player who Summoned it cannot Special Summon monsters from the Extra Deck, except Synchro Monst",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Morph", n = 1, sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "token", count = 1, name = "Gadget Box", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
