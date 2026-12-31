-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1826676, "Toy Knight", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can Special Summon 1 \"Toy Knight\" from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "toy knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
