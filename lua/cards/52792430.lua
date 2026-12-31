-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52792430, "Predaplant Spinodionaea", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can target 1 face-up monster your opponent controls; place 1 Predator Counter on it, and if it is Level 2 or higher, it becomes Level 1 as long as it has a Predator Counter.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Predator", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "After damage calculation, if this card battled a monster with an equal or lower Level: You can Special Summon 1 \"Predaplant\" monster from your Deck, except \"Predaplant Spinodionaea\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "predaplant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
