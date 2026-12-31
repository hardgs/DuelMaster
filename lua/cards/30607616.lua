-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30607616, "Oboro-Guruma, the Wheeled Mayakashi", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "1 Tuner + 1+ non-Tuner monsters / You can only control 1 \"Oboro-Guruma, the Wheeled Mayakashi\". You can only use each of these effects of \"Oboro-Guruma, the Wheeled Mayakashi\" once per turn.\n\u{25cf} If a Synchro Monster in your possession whose original Level is 5 is destroyed by battle or an opponent's c",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
