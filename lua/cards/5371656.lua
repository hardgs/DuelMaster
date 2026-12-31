-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5371656, "Sword of the Soul-Eater", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only equip this card to a Level 3 or lower Normal Monster on your side of the field. When you activate this card, Tribute all Normal Monsters (except Tokens) on your side of the field, except the equipped monster. Increase the ATK of the equipped monster by 1000 points for each Normal Monste",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
