-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62624486, "Masked HERO Dian", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the GY: You can Special Summon 1 Level 4 or lower \"HERO\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "hero" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
