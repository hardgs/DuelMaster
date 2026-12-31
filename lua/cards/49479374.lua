-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49479374, "Quick Charger", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Add 2 Level 4 or lower \"Batteryman\" monsters from your Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "batteryman" }, kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
