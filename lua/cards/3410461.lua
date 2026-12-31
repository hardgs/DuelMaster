-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3410461, "Alba-Lenatus the Abyss Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card is in the GY because it was sent there this turn: You can add 1 \"Polymerization\" Normal Spell or \"Fusion\" Normal Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization", "fusion" }, kind = "spell", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
