-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21623008, "Sky Striker Maneuver - Vector Blast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters in your Main Monster Zone: Each player sends the top 2 cards of their Deck to the GY (or as many as possible, if less than 2), then, if you sent at least 1 card to the GY, and have 3 or more Spells in your GY, you can shuffle all your opponent's monsters from the Extra Mon",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
