-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87614611, "Red Dragon Vase", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"Red Dragon Archfiend\": Draw 2 cards. You cannot Normal or Special Summon monsters the turn you activate this card, and until the end of your opponent's turn after this card is activated.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
