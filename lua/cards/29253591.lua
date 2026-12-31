-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29253591, "Dragunity Couse", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If this card is currently equipped to a monster: You can Special Summon this equipped card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
