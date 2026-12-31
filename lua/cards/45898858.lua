-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45898858, "Bonding - H2O", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 2 \"Hydrogeddon\" and 1 \"Oxygeddon\"; Special Summon 1 \"Water Dragon\" from your hand, Deck, or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "water dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
