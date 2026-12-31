-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60883493, "Vanquish Soul Snow Devil", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Reveal up to 1 each of DARK, EARTH, and FIRE monsters in your hand; apply the following effect(s) in sequence, based on the number revealed.\n\u{25cf} 1+: Inflict 400 damage to your opponent, then you can Special Summon 1 \"Vanquish Soul\" monster from your hand.\n\u{25cf} 2+: Inflict 600 damage to your opponent, als",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "vanquish soul" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "vanquish soul" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
