-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36898537, "Metaphys Horus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can activate the appropriate effect(s), depending on the non-Tuner monster(s) used as Synchro Material; \u{25cf} Normal Monster: This face-up card is unaffected by other card effects this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Effect Monster: You can target 1 other face-up card on the field; negate that ta", "Pendulum Monster: Your opponent chooses 1 monster they control and gives control" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      end
    end,
  }
end)
