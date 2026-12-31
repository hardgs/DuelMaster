-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5861892, "Arcana Force EX - The Light Ruler", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned: Toss a coin and gain the appropriate effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: When this card destroys an opponent's monster by battle and sends it to t", "Tails: During either player's turn, when a Spell/Trap Card, or monster effect, t" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
