-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7336745, "Dinomorphia Intact", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster effect is activated, while you control a \"Dinomorphia\" card: Pay half your LP; negate the activation, and if you do, destroy that monster, also whenever you take battle damage this turn, the damage taken becomes half your LP at that time. During damage calculation, while your LP are 2",
    condition = function(g) return (g.chainLink ~= nil) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "dinomorphia" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
