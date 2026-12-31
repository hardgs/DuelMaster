-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59297550, "Wind-Up Magician", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the effect of a \"Wind-Up\" monster is activated, except \"Wind-Up Magician\": You can Special Summon 1 Level 4 or lower \"Wind-Up\" monster from your Deck in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "wind-up" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
