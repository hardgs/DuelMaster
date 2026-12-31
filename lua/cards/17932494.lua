-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17932494, "Sonic Warrior", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: All Level 2 or lower monsters you currently control gain 500 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 2 }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
