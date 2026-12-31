-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80102359, "Reinforced Human Psychic Borg", function(c)
  c:ignition{
    range = { "grave" },
    description = "Up to twice per turn, you can remove from play 1 Psychic-Type monster from your Graveyard to have this card gain 500 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
