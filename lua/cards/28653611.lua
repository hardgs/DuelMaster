-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28653611, "Infernal Punisher", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Infernal Punisher\" once per turn); \u{25cf} Add 1 WATER Dinosaur monster from your Deck to your hand, then you can Special Summon it if your opponent controls a monster.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tribute 1 monster; Special Summon 1 Level 6 or higher FIRE monster from your han" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "FIRE", kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
