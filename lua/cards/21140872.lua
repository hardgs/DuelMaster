-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21140872, "Red-Eyes Slash Dragon", function(c)
  c:ignition{
    range = { "grave" },
    description = "When a \"Red-Eyes\" monster declares an attack: You can target 1 Warrior monster in your GY; equip it to this card as an Equip Spell with this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster gains 200 ATK. When a card or effect is activated that targ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can Special Summon as many monsters from your GY as possible, that were equipped to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
