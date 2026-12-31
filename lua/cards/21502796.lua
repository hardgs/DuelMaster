-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21502796, "Ryko, Lightsworn Hunter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Apply these effects (simultaneously).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can destroy 1 card on the field.", "Send the top 3 cards of your Deck to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "mill", who = "me", n = 3 })
      end
    end,
  }
end)
