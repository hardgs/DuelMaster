-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62892347, "Arcana Force 0 - The Fool", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned: Toss a coin and gain the appropriate effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: Negate your card effects that target this card, and destroy them.", "Tails: Negate your opponent's card effects that target this card, and destroy th" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
