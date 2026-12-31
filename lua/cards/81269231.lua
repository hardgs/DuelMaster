-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81269231, "Ancient Gear Hydra", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, when this card that was Tribute Summoned by Tributing an \"Ancient Gear\" monster battles an opponent's monster, but the opponent's monster was not destroyed by the battle: You can banish that opponent's monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
