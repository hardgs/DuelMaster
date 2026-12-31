-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64583600, "Wish Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon 2 \"Dragon Tokens\" (Dragon/EARTH/Level 1/ATK 0/DEF 0), also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Level 5 or higher Dragon monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Dragon Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
