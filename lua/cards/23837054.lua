-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23837054, "Ogdoadic Calling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 2 \"Ogdoadic Tokens\" (Reptile/DARK/Level 2/ATK 0/DEF 0), OR if you have 8 or more \"Ogdoadic\" monsters with different names in your GY, you can apply this effect instead.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 2 Reptile monsters with different names from your GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Reptile", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
      end
    end,
  }
end)
