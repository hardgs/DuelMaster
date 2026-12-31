-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31181711, "Superheavy Samurai Soulshield Wall", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When the monster equipped with this card by this effect is targeted for an attack: You can send this Equip Card to the Graveyard; negate that attack, but the equipped monster's DEF becomes 0.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "def", value = 0 })
    end,
  }
end)
