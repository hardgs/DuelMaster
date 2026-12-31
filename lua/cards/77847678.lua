-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77847678, "Shien's Scheme", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "If a \"Six Samurai\" monster you control is destroyed by battle: Special Summon up to 2 \"Six Samurai\" monsters from your hand.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "six samurai" }, kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "six samurai" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
