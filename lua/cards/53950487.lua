-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53950487, "Battlewasp - Halberd the Charge", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per battle, during damage calculation, if this card attacks an opponent's monster with equal or higher ATK (Quick Effect): You can halve the ATK of that opponent's monster, during that damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card inflicts battle damage to your opponent: You can inflict 200 damage to your opponent for each \"Battlewasp\" monster you control.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
