-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46273941, "Pere-Zenet Em Heru", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Ritual Summon 1 \"Zenet\" Ritual Monster from your hand or GY, by sending Normal Monster Cards with different names from your hand, Deck, and/or face-up field to the GY whose total Levels equal or exceed its Level, then you can equip 1 Normal Monster from your GY to it as an Equ",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "zenet" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "hand", "monster" }, filter = { kind = "monster", isNormal = true, faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "non-Token", atk = 0, def = 0, level = 1 })
    end,
  }
end)
