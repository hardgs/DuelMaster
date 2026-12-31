-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57995165, "Extra-Foolish Burial", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Pay half your LP; send 1 monster from your Extra Deck to the GY. You cannot Set Spells/Traps during the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
