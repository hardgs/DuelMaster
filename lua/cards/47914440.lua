-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47914440, "Lane Restriction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is activated: You can Special Summon 1 of your banished monsters to your rightmost Main Monster Zone. If your opponent would Normal or Special Summon a monster(s) in their Main Monster Zone, they must use their leftmost zone(s) that can be used.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
