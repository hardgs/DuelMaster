-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77894049, "Vanquish Soul Rocks", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Gains the following effects, based on the Attributes of its attached materials.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "DARK: All monsters your opponent controls lose 800 ATK.", "FIRE: \"Vanquish Soul\" monsters you control gain 1000 ATK.", "EARTH: You can detach 1 material from this card; destroy 1 card your opponent co" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -800, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "vanquish soul" }, attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
