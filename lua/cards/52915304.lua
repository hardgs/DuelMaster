-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52915304, "Zombyra", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: You lose 500 LP, and if you do, this card gains 500 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When a monster is destroyed by battle: You can equip this card from your GY to the monster that destroyed that monster, then you can destroy the 1 monster your opponent controls with the highest ATK (your choice, if tied).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
