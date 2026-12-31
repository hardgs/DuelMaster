-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90374791, "Armed Changer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 Equip Spell Card from your hand to the Graveyard to activate this card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
