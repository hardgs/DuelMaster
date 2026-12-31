-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62125438, "Synchron Carrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can Normal Summon 1 \"Synchron\" monster in addition to your Normal Summon/Set.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only gain this effect once per turn.) If another \"Synchron\" monster is sent to your Graveyard as a Synchro Material for the Synchro Summon of a Warrior or Machine-Type Synchro Monster, while you control this card: You can Special Summon 1 \"Synchron Token\" (Machine-Type/EARTH/Level 2/ATK 100",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Synchron", atk = 0, def = 0, level = 2, attribute = "EARTH" })
    end,
  }
end)
