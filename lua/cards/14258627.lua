-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14258627, "Gaia Plate the Earth Giant", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Special Summon this card by removing from play any 2 Rock-Type monsters in your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, remove from play 1 Rock-Type monster in your Graveyard, or send this card to the Graveyard.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
