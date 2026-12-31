-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61181383, "Battery Charger", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 500 Life Points. Special Summon 1 \"Batteryman\" monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "batteryman" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
