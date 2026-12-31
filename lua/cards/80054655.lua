-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80054655, "Crossroad Sonic Chick", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Tuner(s) is sent to your GY, even during the Damage Step: You can Special Summon this card from your GY (if it was there when the monster was sent) or hand (even if not), but banish it when it leaves the field, then if \"Junk Warrior\" or a monster that mentions it (except this card) is on the fi",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", atkMin = 1900 }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
