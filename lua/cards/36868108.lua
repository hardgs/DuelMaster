-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36868108, "Armored Glass", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Negate the effects of all Equip Cards on the field during the turn this card is activated.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
