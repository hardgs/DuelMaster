-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97452817, "Arcana Force XVIII - The Moon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: During your Standby Phase, you can Special Summon 1 \"Moon Token\" (Fairy-Type/LIGHT/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: During each of your End Phases, select 1 monster you control and give con" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "event", n = { min = 1, max = 99, all = true } }, who = "opponent" })
      end
    end,
  }
end)
