-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16970158, "Call of the Grave", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent activates \"Monster Reborn\": Negate the effect of that \"Monster Reborn\".",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "monster reborn" }, kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
