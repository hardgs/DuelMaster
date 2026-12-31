-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3493058, "Dicephoon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Roll a six-sided die and apply the result.\n\u{25cf} 2, 3, or 4: Destroy 1 Spell/Trap on the field.\n\u{25cf} 5: Destroy 2 Spells/Traps on the field.\n\u{25cf} 1 or 6: You take 1000 damage.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "damage", n = 1000, who = "me" })
    end,
  }
end)
