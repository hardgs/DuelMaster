-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59913418, "Demise, Supreme King of Armageddon", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Ritual Summoned card is on the field, your Ritual Monsters cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 2000 LP; destroy as many other cards on the field as possible, and if you do, inflict 200 damage to your opponent for each destroyed card they controlled.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
