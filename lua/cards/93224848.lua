-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93224848, "Phantasmal Martyrs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only while you have 2 or more cards in your hand, and control a face-up \"Uria, Lord of Searing Flames\" or \"Hamon, Lord of Striking Thunder\". Send your entire hand to the Graveyard to Special Summon 3 \"Phantasmal Martyr Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Attack Position.",
    condition = function(g) return #g:hand(g.player) >= 2 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "token", count = 3, name = "Phantasmal Martyr Tokens", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
