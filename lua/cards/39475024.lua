-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39475024, "Gashadokuro, the Skeletal Mayakashi", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "1 Tuner + 1+ non-Tuner monsters / You can only control 1 \"Gashadokuro, the Skeletal Mayakashi\". You can only use each of these effects of \"Gashadokuro, the Skeletal Mayakashi\" once per turn.\n\u{25cf} If a Link Monster in your possession is destroyed by battle or an opponent's card effect while this card is",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
