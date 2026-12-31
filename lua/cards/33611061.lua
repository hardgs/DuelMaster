-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33611061, "Bujinunity", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no other cards and have at least 1 other card in your hand: Shuffle all Beast-Warrior-Type \"Bujin\" monsters from your Graveyard into the Deck (min. 1), and if you do, send your entire hand to the Graveyard (min. 1), then you can add up to 3 Beast-Warrior-Type \"Bujin\" monsters with dif",
    condition = function(g) return ((#g:monsters(g.player) + #g:spellTraps(g.player)) == 1) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "bujin" }, race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "bujin" }, race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 3 } }, reveal = true })
    end,
  }
end)
