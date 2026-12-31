-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2333466, "Gandora-G the Dragon of Destruction", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control \"Shining Sarcophagus\": You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can pay half your LP; destroy as many other cards on the field as possible, and if you do, banish them, then Special Summon 1 Level 7 or lower monster that mentions \"Shining Sarcophagus\" from your Deck, and increase its Level by the number of cards destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "shining sarcophagus" }, kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
