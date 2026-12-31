-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73575650, "Subterror Succession", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects, also, after that, Set this card face-down instead of sending it to the GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 monster from your hand or face-up field to the GY, and if you do, add 1 F", "Send 1 Flip monster from your hand or face-up field to the GY, and if you do, ad" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
