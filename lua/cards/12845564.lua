-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12845564, "Angelechy Endgame Problem", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card gains the following effects, based on the number of \"Angelechy\" Monster Cards in your Spell & Trap Zone.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Once per turn, during your opponent's Standby Phase: You can draw 1 card.", "2+: When your opponent would Special Summon a monster(s), you choose the zone(s)", "3+: Once per turn, you can activate 1 \"Angelechy\" Trap Card the turn it was Set.", "4+: Once per turn, when your opponent Special Summons a monster(s) (except durin", "5: Once per turn: You can Special Summon 1 \"Angelechy\" monster from your Extra D" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 4 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 5 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "angelechy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
