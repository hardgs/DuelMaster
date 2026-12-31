-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61692648, "Lionhearted Locomotive", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: Its ATK becomes half its original ATK until the end of the Damage Step.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
