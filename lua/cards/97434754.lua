-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97434754, "Artmage Litera", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you control an \"Artmage\" card: You can Special Summon this card from your hand, then you can add 1 \"Artmage\" card from your GY to your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "artmage" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your opponent's Main Phase (Quick Effect): You can Special Summon 1 \"Artmage\" monster from your hand or GY, except \"Artmage Litera\", then return this card from the field to the hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "artmage" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
