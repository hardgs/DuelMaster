-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40005099, "Shiranui Style Synthesis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control no monsters: You can send 1 card from your hand to the Graveyard, then activate 1 of these effects.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 Zombie-Type monster with 0 DEF in your Graveyard; Special Summon it.", "Target 1 of your banished Zombie-Type monsters with 0 DEF; return it to the Grav" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
