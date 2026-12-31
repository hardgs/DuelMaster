-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47882565, "Rank-Up-Magic Cipher Ascension", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During either player's Main Phase: Target 1 \"Cipher\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Cipher\" Xyz Monster that is 1 Rank higher than that target, by using that target as the Xyz Material. (This Special Summon is treated as an Xyz Summon. Xyz Materials attached to that",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "cipher" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card gains 500 ATK for each Level 4 or higher monster you control." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
