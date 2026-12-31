-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91662792, "Gusto Egul", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 Level 4 or lower non-Tuner \"Gusto\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gusto" }, kind = "monster", levelMax = 4, nonTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
