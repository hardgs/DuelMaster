-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56677752, "Performapal Odd-Eyes Butler", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can add 1 \"Odd-Eyes\" Pendulum Monster from your GY to the Extra Deck face-up, and if you do, negate the attack, then you can gain LP equal to that Pendulum Monster's ATK.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY: You can target 1 \"Performapal\" or \"Odd-Eyes\" Monster Card you control, except \"Performapal Odd-Eyes Butler\"; Special Summon this card, then destroy that card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "performapal", "odd-eyes", "performapal odd-eyes butler" }, kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
