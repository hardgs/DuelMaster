-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72374522, "Thorn Fangs of Violet Poison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card is always treated as a \"Predap\" card.)\nTarget 1 \"Starving Venom Fusion Dragon\" you control; it cannot attack for the rest of this turn, also destroy as many monsters your opponent controls as possible with less ATK than that monster, then you can discard your entire hand, and if you do, i",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "starving venom fusion dragon" }, race = "Dragon", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
