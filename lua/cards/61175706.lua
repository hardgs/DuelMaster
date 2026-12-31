-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61175706, "Arcana Force IV - The Emperor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: All \"Arcana Force\" monsters you control gain 500 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: All \"Arcana Force\" monsters you control lose 500 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "arcana force" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      end
    end,
  }
end)
