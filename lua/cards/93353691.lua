-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93353691, "Driven Daredevil", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle when attacked by a monster with higher ATK.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "After damage calculation, if this card was attacked by a monster with higher ATK: Destroy the opponent's monster it battled.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
