-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70366448, "Drastic Draw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish all monsters you control (min. 2); draw 3 cards. You cannot Normal or Special Summon the turn you activate this card, except Cyberse monsters.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
