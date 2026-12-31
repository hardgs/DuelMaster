-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12877076, "Awakening of the Crystal Ultimates", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 \"Ultimate Crystal\" monster in your hand, then activate 1 of these effects. If you control an \"Ultimate Crystal\" monster, you can activate 1 or 2 of these effects in sequence, instead (and do not have to reveal a monster).",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take 1 \"Rainbow Bridge\" card or 1 \"Rainbow Refraction\" from your Deck, and eithe", "Special Summon 1 \"Crystal Beast\" Monster Card from your hand, Deck, GY, or Spell" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
