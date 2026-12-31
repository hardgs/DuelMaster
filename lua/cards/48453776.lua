-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48453776, "Sky Scourge Norleras", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 1000 Life Points to send all cards on the field and in both players' hands to the Graveyard, then you draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
