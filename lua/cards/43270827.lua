-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43270827, "Therion Cross", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect, while you control a \"Therion\" monster: You can activate 1 of these effects; \u{25cf} Negate that effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "therion" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish that monster. If you have \"Endless Engine Argyro System\" in your GY at ac" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
