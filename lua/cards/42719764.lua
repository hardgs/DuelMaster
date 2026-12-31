-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42719764, "Summon Shock", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster(s) is Normal or Special Summoned, place 1 Summon Counter on this card (max. 4). If the 4th Summon Counter is placed on this card: Remove all Summon Counters from this card, and if you do, send all monsters on the field to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
