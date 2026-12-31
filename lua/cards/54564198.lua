-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54564198, "Monster Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If a monster(s) was destroyed by battle this turn: Send 1 \"Monster Reborn\" from your hand or Deck to the GY, then target 1 monster in either GY; Special Summon that monster to your field. (This is treated as a Special Summon by the effect of \"Monster Reborn\".)",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "monster reborn" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
