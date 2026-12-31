-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68054593, "Fiery Fervor", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster you control; equip this card to that target. If your opponent controls a monster with ATK higher than that same monster's original ATK, the ATK of the equipped monster becomes double the equipped monster's original ATK, during the Damage Step only.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
