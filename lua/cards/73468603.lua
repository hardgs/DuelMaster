-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73468603, "Set Rotation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Set 2 Field Spells with different names from your Deck on the field (1 on your field, and 1 on your opponent's field). While either of those cards remain Set on the field, neither player can activate or Set other Field Spells.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { isFieldSpell = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
