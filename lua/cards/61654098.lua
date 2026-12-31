-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61654098, "World Legacy Discovery", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"World Chalice\" monsters on the field gain 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "world chalice" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a face-up \"World Chalice\" monster you control is destroyed by battle, or leaves the field because of an opponent's card effect: You can target 1 \"World Chalice\" monster in your GY; Special Summon it in Defense Position.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "world chalice" }, kind = "monster", faceUp = true }, g.event.card, g)) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "world chalice" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
