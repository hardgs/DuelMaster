-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10485110, "Ocean Dragon Lord - Neo-Daedalus", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can send \"Umi\" you control to the Graveyard to send all cards in both players' hands and on the field to the Graveyard, except this card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { names = { "umi" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
