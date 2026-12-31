-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90587641, "Superheavy Samurai Commander Shanawo", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares an attack: You can Special Summon this card, then if you have no Spells/Traps in your GY, change that opponent's monster's ATK to 0, also negate its effects.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Battle Phase, if you control this Synchro Summoned card (Quick Effect): You can Special Summon 1 \"Superheavy Samurai\" Monster Card from your GY or face-up Spell & Trap Zone, then you can place this card in your Pendulum Zone.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "superheavy samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
