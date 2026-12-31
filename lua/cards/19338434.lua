-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19338434, "Mimighoul Fork", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-down monster your opponent controls; your opponent chooses 1 of the following effects, and you apply that effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change it to face-up Attack or Defense Position.", "Send it to the GY, then its owner draws 2 cards. You can banish this card from y" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mimighoul fork" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
