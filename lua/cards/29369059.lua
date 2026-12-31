-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29369059, "Yummy\u{2606}Surprise", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Yummy\u{2606}Surprise\" once per turn); \u{25cf} Target 2 LIGHT Beast monsters you control and 2 cards your opponent controls; return them to the hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Yummy\" monster from your hand or GY, but it cannot attack dire", "Return 1 Field Spell from your face-up field or GY to the hand, then you can pla" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "yummy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "spell", isFieldSpell = true, faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
