-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47963370, "Magician of Chaos", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Spell/Trap Card or effect is activated (Quick Effect): You can target 1 card on the field; destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this Ritual Summoned card is destroyed by battle or card effect: You can Special Summon 1 \"Chaos\" or \"Black Luster Soldier\" Ritual Monster from your hand, except \"Magician of Chaos\", ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "chaos", "black luster soldier" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
