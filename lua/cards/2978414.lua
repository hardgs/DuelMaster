-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2978414, "Number 46: Dragluon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control no other monsters: You can detach 1 Xyz Material from this card, then activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 Dragon-Type monster from your hand.", "Target 1 Dragon-Type monster your opponent controls; take control of that target", "Dragon-Type monsters your opponent controls cannot activate their effects until " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "opponent", filter = { race = "Dragon", kind = "monster" } }, who = "me" })
      end
    end,
  }
end)
