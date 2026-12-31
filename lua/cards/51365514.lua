-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51365514, "Hieratic Seal of Supremacy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Hieratic\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "hieratic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
