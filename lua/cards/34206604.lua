-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34206604, "Magical Scientist", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Pay 1000 Life Points to Special Summon 1 level 6 or lower Fusion Monster from your Extra Deck in face-up Attack or Defense Position. That Fusion Monster cannot attack your opponent's Life Points directly, and is returned to your Extra Deck at the end of the turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", levelMax = 6, isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
