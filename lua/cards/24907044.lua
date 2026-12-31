-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24907044, "Abyss Actor - Leading Lady", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when you take battle damage from an opponent's attacking monster: You can activate 1 of these effects; \u{25cf} That opponent's monster loses ATK equal to the damage you took (even if this card leaves the field).",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 face-up \"Abyss Actor\" Pendulum Monster from your Extra Deck to your hand w" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "abyss actor" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when battle damage is inflicted: You can target 1 face-up monster your opponent controls; it loses ATK equal to that battle damage.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle, or if this card in its owner's Monster Zone is destroyed by an opponent's card effect: You can Set 1 \"Abyss Script\" Spell directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abyss script" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
