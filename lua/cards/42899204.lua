-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42899204, "Evil Eye Mesmerism", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent Special Summons a monster(s): Activate this card by targeting 1 of those Summoned monsters in Attack Position, with less ATK than an \"Evil Eye\" monster you control; take control of that monster. When that monster leaves the field, destroy this card. While \"Evil Eye of Selene\" is i",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "event", n = { min = 1, max = 99, all = true } }, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
