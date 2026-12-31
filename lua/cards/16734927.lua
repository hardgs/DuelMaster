-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16734927, "Ectoplasmic Fortification", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} If you control no monsters: Add 1 Level 6 Zombie monster or 1 \"Call of the Forgotten\" from your Deck to your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Zombie monsters you control gain 400 ATK, then you can draw cards equal to the n" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, atk = 400, dur = "end_turn" })
      end
    end,
  }
end)
