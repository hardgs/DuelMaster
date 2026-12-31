-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15758127, "Ursarctic Quint Charge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 700 LP, then activate 1 of the following effects; \u{25cf} Add 1 \"Ursarctic\" monster from your GY to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tribute 2 \"Ursarctic\" monsters (even if face-down), and if you do, Special Summo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "ursarctic" }, kind = "monster", faceUp = false }, n = { min = 1, max = 2 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
    end,
  }
end)
