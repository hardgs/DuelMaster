-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52394047, "Gladiator Naumachia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can shuffle 1 \"Gladiator Beast\" monster from your hand or GY into the Main Deck, then target 1 \"Gladiator Beast\" monster you control; it gains ATK equal to its original DEF until the end of this turn (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card in the Spell & Trap Zone is destroyed by card effect: You can activate this effect; this turn, \"Gladiator Beast\" monsters you control cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
