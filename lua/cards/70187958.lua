-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70187958, "Dark Desertapir", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card is removed from play, you can select 1 Level 4 or lower Beast-Type monster in your Graveyard and Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
