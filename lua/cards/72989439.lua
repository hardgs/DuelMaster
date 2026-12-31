-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72989439, "Black Luster Soldier - Envoy of the Beginning", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 monster on the field; banish it. This card cannot attack the turn this ", "If this attacking card destroys an opponent's monster by battle: It can make a s" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "both", filter = { kind = "monster" } } })
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      end
    end,
  }
end)
