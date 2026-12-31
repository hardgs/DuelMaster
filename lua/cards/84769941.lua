-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84769941, "Super Anti-Kaiju War Machine Mecha-Dogoran", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) while your opponent controls a \"Kaiju\" monster. You can only control 1 \"Kaiju\" monster. Once per turn: You can remove 2 Kaiju Counters from anywhere on the field; equip 1 \"Kaiju\" monster from your hand or Graveyard to thi",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Kaiju", n = 2, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
