-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15216188, "Time Engine", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "(This card is always treated as a \"Metalmorph\" card.)\nIf a monster(s) you control is destroyed by battle or an opponent's card effect: Target 1 of those monsters; Special Summon it, then if you Special Summoned a Level 5 or higher Machine monster by this effect and have a \"Metalmorph\" Trap on your f",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy as many monsters your opponent controls as possible, then you can inflic" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
