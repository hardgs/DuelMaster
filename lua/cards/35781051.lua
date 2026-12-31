-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35781051, "Arcana Force III - The Empress", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: Each time your opponent Normal Summons or Sets a monster, you can Special Summon 1 \"Arcana Force\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: Each time your opponent Normal Summons or Sets a monster, send 1 card fro" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
