-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6387204, "Number C6: Chronomaly Chaos Atlandis", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 monster your opponent controls; equip that target to this card as an Equip Spell Card whose effect makes this monster gain 1000 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can detach 3 Xyz Materials from this card and send all \"Number\" monsters equ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "number" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
