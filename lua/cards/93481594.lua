-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93481594, "Solfachord Happiness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Solfachord Happiness\" once per turn); \u{25cf} Discard 1 card, and if you do, add 2 \"Solfachord\" Pendulum Monsters with different Scales from your Deck to your hand, then you can Special Summon \"Solfachord\" Pendulum Monsters from your hand, ",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During your Main Phase this turn, you can conduct 1 Pendulum Summon of a \"Solfac", "Special Summon 2 \"Solfachord\" cards from your Pendulum Zones." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "pendulumSummon" })
        kit.op(g, { op = "pendulumSummon" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "solfachord" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
      end
    end,
  }
end)
