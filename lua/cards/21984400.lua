-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21984400, "Beast Magic Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Remove Spell Counters from your field to activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2: Return 1 \"Mythical Beast\" Pendulum Monster you control to the hand.", "4: Special Summon 1 face-up \"Mythical Beast\" Pendulum Monster from your Extra De", "6: Special Summon 1 face-up Pendulum Monster from your Extra Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "mythical beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "mythical beast" }, race = "Beast", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
