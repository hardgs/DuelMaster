-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61944066, "Nouvelles Recipe Book \"Recettes de Nouvellez\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you Special Summon a Ritual Monster(s) (except during the Damage Step): You can target 1 of them; add 1 \"Recipe\" or \"Nouvelles\" card from your Deck to your hand, except a Continuous Spell, and if you do, increase that monster's Level by 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "recipe", "nouvelles" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
