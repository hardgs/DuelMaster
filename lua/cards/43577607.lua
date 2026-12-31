-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43577607, "Yang Zing Prana", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card gains these effects, based on the number of different Attributes the \"Yang Zing\" monsters in your Graveyard have.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2 or more: All \"Yang Zing\" monsters you control gain 500 ATK.", "3 or more: If a \"Yang Zing\" monster(s) you control would be destroyed by battle ", "4 or more: Your opponent cannot Set monsters. Change all face-up monsters your o", "5 or more: You can send this card to the Graveyard; destroy all cards on the fie" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "yang zing" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
      if opt == 4 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
