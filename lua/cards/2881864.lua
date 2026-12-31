-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2881864, "Naglfar, Generaider Boss of Fire", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) you control would be destroyed by battle or card effect, you can destroy 1 \"Generaider\" monster or 1 Beast-Warrior monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "generaider" }, race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
