-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13361027, "Dragunity Darkspear", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 Dragon-Type \"Dragunity\" monster to select 1 Level 4 or lower Winged Beast-Type monster in your Graveyard, and Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "dragunity" }, race = "Winged Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
