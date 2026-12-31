-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80635735, "Invoked De Anima", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can activate 1 of these effects; \u{25cf} Destroy all monsters your opponent controls that were Special Summoned from the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all Spells/Traps your opponent controls. When your opponent activates a " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "aleister" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
