-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20447641, "Qlife's End", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon this card as an Effect Monster (Machine-Type/EARTH/Level 4/ATK 1800/DEF 1000). (This card is NOT treated as a Trap Card.) During the turn this card was Summoned this way, \"Qli\" Spell/Trap Cards you control cannot be destroyed by card effects. If Summoned this way, this card can be tre",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "spelltrap", filter = { names = { "qli" }, kind = "spelltrap" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "apoqliphort" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
