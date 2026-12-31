-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89609515, "Laval Phlogis", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard: All \"Laval\" monsters you currently control gain 300 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "laval" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
