-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7030340, "Factory of 100 Machines", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Remove from play all \"Morphtronic\" monsters from your Graveyard. Target face-up Machine-Type monster you control gains 200 ATK for each card removed, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Machine", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
