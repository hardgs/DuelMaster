-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17536995, "Heraldry Change", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: Special Summon 1 \"Heraldic Beast\" monster from your hand, then end the Battle Phase.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
