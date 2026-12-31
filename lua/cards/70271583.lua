-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70271583, "Karakuri Watchdog mdl 313 \"Saizan\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you take Battle Damage from a battle involving this card, all face-up \"Karakuri\" monsters you control gain 800 ATK and DEF until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "karakuri" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
