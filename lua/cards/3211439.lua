-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3211439, "Forbidden Apocrypha", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 1 monster card type (Fusion, Synchro, or Xyz); if 2 or more monsters of the declared type are on the field, make each player send all monsters of that type from their field to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
