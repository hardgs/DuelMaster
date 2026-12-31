-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15635751, "Camelot, Realm of Noble Knights and Noble Arms", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a \"Noble Knight\" card(s) you control would be destroyed by battle or card effect, you can destroy 1 Equip Card you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish this card (until the next Standby Phase), and if you do, place 1 \"Noble Knights of the Round Table\" from your hand, Deck, or GY, face-up in your Field Zone, then you can Special Summon 1 \"Artorigus\" monster, or add to your hand 1 \"Noble Arms\" card, from your De",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave", "hand" }, filter = { names = { "artorigus", "noble arms" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
