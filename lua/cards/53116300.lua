-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53116300, "Steelswarm Caller", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a \"Steelswarm\" monster is Tribute Summoned face-up by Tributing this card: You can Special Summon 1 Level 4 or lower \"Steelswarm\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "steelswarm" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
