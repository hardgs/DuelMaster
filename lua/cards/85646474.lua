-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85646474, "Gravekeeper's Nobleman", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card you control is destroyed by battle with an opponent's attacking monster and sent to your Graveyard: You can Special Summon 1 \"Gravekeeper's\" monster from your Deck in face-down Defense Position, except \"Gravekeeper's Nobleman\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gravekeeper's", "gravekeeper's nobleman" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
