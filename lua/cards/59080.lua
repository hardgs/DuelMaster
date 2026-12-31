-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59080, "Magia Magic - Thunder of Judgment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Magistus\" and \"Endymion\" card.)\nSend 1 other face-up \"Magistus\" card you control to the GY, or remove 2 Spell Counters from your field, then activate 1 of these effects (but you can only use each effect of \"Magia Magic - Thunder of Judgment\" once per turn); \u{25cf} Speci",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "magistus" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 other card on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
