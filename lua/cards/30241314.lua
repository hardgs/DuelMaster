-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30241314, "Macro Cosmos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When this card resolves: You can Special Summon 1 \"Helios - The Primordial Sun\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "helios - the primordial sun" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
