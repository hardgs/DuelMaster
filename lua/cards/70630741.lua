-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70630741, "Rescue Warrior", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle, select 1 face-up monster your opponent controls that you own, and take control of it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "event", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
