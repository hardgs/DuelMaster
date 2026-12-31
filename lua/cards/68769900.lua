-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68769900, "Redbeard, the Plunder Patroll Matey", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can Special Summon 1 \"Plunder Patroll\" monster from your Extra Deck with the same Attribute as a monster your opponent controls or is in their GY, and if you do, equip this card you control to it.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "plunder patroll" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the hand or Monster Zone to the GY: You can target 1 \"Plunder Patroll\" monster you control, except \"Redbeard, the Plunder Patroll Matey\"; equip this card to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "plunder patroll", "redbeard, the plunder patroll matey" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
