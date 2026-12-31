-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42237854, "Metalhold the Moving Blockade", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by targeting any number of Level 4 Machine-Type monsters you control; Special Summon this card as an Effect Monster (Machine-Type/EARTH/Level 4/ATK 0/DEF 0), then equip those face-up monsters to this card. (This card is also still a Trap Card.) If Summoned this way, this card gain",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "statPer", sel = { t = "self", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "permanent" })
    end,
  }
end)
