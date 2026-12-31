-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30010480, "Gouki Thunder Ogre", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a monster(s) this card points to is destroyed by battle or card effect: You can make this card gain 400 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
