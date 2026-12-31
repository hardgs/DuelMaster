-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27753563, "Uradora of Fate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 LP, then target 1 face-up monster you control; it gains 1000 ATK until the end of your opponent's turn, and if it does, apply this effect until the end of your opponent's turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Each time it destroys an opponent's monster by battle: You can reveal the bottom" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
