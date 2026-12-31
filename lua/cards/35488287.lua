-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35488287, "Brotherhood of the Fire Fist - Panda", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you activate a \"Fire Formation\" Spell/Trap Card (except during the Damage Step): You can Special Summon this card from your hand, then you can Special Summon 1 \"Fire Fist\" monster from your GY, except \"Brotherhood of the Fire Fist - Panda\", also you cannot Special Summon monsters for the rest of ",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "fire fist" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
