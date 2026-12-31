-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45653036, "Rain Storm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 \"Cloudian\" monster you control. Reduce that monster's ATK by 1000 or 2000 points, and apply the appropriate effect: \u{25cf} 1000 points: Destroy 1 Spell or Trap Card your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2000 points: Destroy 2 cards your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 2, max = 2 } } })
      end
    end,
  }
end)
