-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45951104, "Bot Herder", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 monster your opponent controls, that is a face-up monster you own or a face-down Defense Position monster; if that monster is no longer on the field, or is a monster you own (if face-down, reveal it briefly to check), apply these effects in sequence.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Inflict 200 damage to your opponent.", "Take control of all monsters your opponent controls, except that monster." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 200, who = "opponent" })
      end
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, who = "me" })
      end
    end,
  }
end)
