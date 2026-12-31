-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32775808, "Archfiend's Manifestation", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this Fusion Summoned card you control is sent to your GY by an opponent's card: You can Special Summon 1 \"Summoned Skull\" from your hand, Deck, or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "summoned skull" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
