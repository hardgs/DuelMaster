-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63972571, "King Beast Barbaros", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can attack all monsters your opponent controls once each. You can only use each of the following effects of \"King Beast Barbaros\" once per turn.\n\u{25cf} You can Tribute monsters whose total Levels equal 8 or more; Special Summon this card from your hand.\n\u{25cf} You can banish 1 \"Barbaros\" monster fro",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "barbaros" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
