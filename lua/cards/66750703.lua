-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66750703, "Fire Fortress atop Liang Peak", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can remove Fire Fist Counters from your field to activate 1 of these effects; \u{25cf} 2: If your Beast-Warrior monster attacks this turn, your opponent cannot activate cards or effects until the end of the Damage Step.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "6: Add 1 Beast-Warrior monster from your Deck to your hand.", "10: Special Summon 1 Beast-Warrior monster from your Deck or Extra Deck, ignorin" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
