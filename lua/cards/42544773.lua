-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42544773, "Spenta, the Magistus Sealer", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then activate 1 of these effects; \u{25cf} Add 1 \"Magistus\" monster from your Deck to your hand, except \"Spenta, the Magistus Sealer\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Halve the ATK of 1 monster your opponent controls until the end of this turn. Yo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "end_turn" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
