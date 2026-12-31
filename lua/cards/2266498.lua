-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2266498, "Vendread Reunion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Reveal 1 \"Vendread\" Ritual Monster in your hand, Special Summon any number of your banished \"Vendread\" monsters with different names, in face-down Defense Position, whose total Levels exactly equal the Level of the revealed Ritual Monster, Tribute all those face-down Defense Position monsters, then ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "vendread" }, kind = "monster", isRitual = true, faceUp = false }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
