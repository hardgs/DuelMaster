-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68875140, "Hard-sellin' Goblin", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster you control inflicts Battle Damage to your opponent, return 1 card in your opponent's Spell & Trap Card Zone to its owner's hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
